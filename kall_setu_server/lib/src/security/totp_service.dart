import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';

/// RFC 6238 TOTP & recovery-code cryptography helpers.
///
/// Security rules:
/// - TOTP secrets are encrypted at rest with AES-256-GCM before DB storage.
/// - Recovery codes are stored strictly as salted SHA-256 hashes.
/// - Code comparisons use constant-time equality.
/// - Never log plaintext secrets, codes, or recovery phrases.
class TotpService {
  static const String _base32Alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
  static const int periodSeconds = 30;
  static const int codeDigits = 6;
  static final Random _csprng = Random.secure();
  static final AesGcm _aesGcm = AesGcm.with256bits();

  /// Generates a 160-bit cryptographically random Base32 TOTP secret.
  static String generateBase32Secret({int numBytes = 20}) {
    final bytes = List<int>.generate(numBytes, (_) => _csprng.nextInt(256));
    return _base32Encode(bytes);
  }

  /// Builds a standard `otpauth://` URI compatible with authenticator apps.
  static String buildOtpAuthUri({
    required String issuer,
    required String accountLabel,
    required String base32Secret,
  }) {
    final encodedIssuer = Uri.encodeComponent(issuer);
    final encodedAccount = Uri.encodeComponent(accountLabel);
    return 'otpauth://totp/$encodedIssuer:$encodedAccount'
        '?secret=$base32Secret&issuer=$encodedIssuer'
        '&algorithm=SHA1&digits=$codeDigits&period=$periodSeconds';
  }

  /// Computes the 6-digit TOTP code for a specific 30-second [timeStep].
  static String generateCodeForStep(String base32Secret, int timeStep) {
    final key = _base32Decode(base32Secret);
    final counterBytes = Uint8List(8);
    var value = timeStep;
    for (var i = 7; i >= 0; i--) {
      counterBytes[i] = value & 0xff;
      value >>= 8;
    }

    final hmac = crypto.Hmac(crypto.sha1, key);
    final digest = hmac.convert(counterBytes).bytes;
    final offset = digest.last & 0x0f;
    final binary =
        ((digest[offset] & 0x7f) << 24) |
        ((digest[offset + 1] & 0xff) << 16) |
        ((digest[offset + 2] & 0xff) << 8) |
        (digest[offset + 3] & 0xff);
    final otp = binary % 1000000;
    return otp.toString().padLeft(codeDigits, '0');
  }

  /// Returns the matched time step when [code] is valid within ±1 step,
  /// or `null` when invalid or already used ([lastUsedTimeStep]).
  static int? verifyTotpCode({
    required String base32Secret,
    required String code,
    required DateTime nowUtc,
    int? lastUsedTimeStep,
  }) {
    final clean = code.replaceAll(RegExp(r'\s+'), '');
    if (!RegExp(r'^\d{6}$').hasMatch(clean)) return null;

    final currentStep = nowUtc.millisecondsSinceEpoch ~/ 1000 ~/ periodSeconds;
    for (final delta in [0, -1, 1]) {
      final candidateStep = currentStep + delta;
      if (candidateStep < 0) continue;
      if (lastUsedTimeStep != null && candidateStep <= lastUsedTimeStep) {
        continue;
      }
      final expected = generateCodeForStep(base32Secret, candidateStep);
      if (_constantTimeEquals(clean, expected)) {
        return candidateStep;
      }
    }
    return null;
  }

  /// Encrypts [plaintext] using AES-256-GCM keyed via SHA-256 of [masterKey].
  static Future<String> encryptSecret(
    String plaintext,
    String masterKey,
  ) async {
    final derivedKey = await _deriveKey(masterKey);
    final nonce = _aesGcm.newNonce();
    final box = await _aesGcm.encrypt(
      utf8.encode(plaintext),
      secretKey: derivedKey,
      nonce: nonce,
    );
    return '${base64Encode(box.nonce)}:${base64Encode(box.cipherText)}:${base64Encode(box.mac.bytes)}';
  }

  /// Decrypts an AES-256-GCM blob produced by [encryptSecret].
  static Future<String> decryptSecret(
    String encoded,
    String masterKey,
  ) async {
    final parts = encoded.split(':');
    if (parts.length != 3) {
      throw const FormatException('Invalid encrypted secret format.');
    }
    final derivedKey = await _deriveKey(masterKey);
    final box = SecretBox(
      base64Decode(parts[1]),
      nonce: base64Decode(parts[0]),
      mac: Mac(base64Decode(parts[2])),
    );
    final clearBytes = await _aesGcm.decrypt(box, secretKey: derivedKey);
    return utf8.decode(clearBytes);
  }

  /// Generates [count] human-readable one-time recovery codes.
  static List<String> generateRecoveryCodes({int count = 8}) {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    return List<String>.generate(count, (_) {
      final raw = List<String>.generate(
        8,
        (_) => chars[_csprng.nextInt(chars.length)],
      ).join();
      return '${raw.substring(0, 4)}-${raw.substring(4, 8)}';
    });
  }

  /// Hashes a recovery code with a fresh 128-bit random salt (`salt:sha256`).
  static String hashRecoveryCode(String code) {
    final normalized = _normalizeRecoveryCode(code);
    final saltBytes = List<int>.generate(16, (_) => _csprng.nextInt(256));
    final saltB64 = base64Encode(saltBytes);
    final digest = crypto.sha256
        .convert(utf8.encode('$saltB64:$normalized'))
        .toString();
    return '$saltB64:$digest';
  }

  /// Returns index of the matching salted hash, or `-1` if no code matches.
  static int matchRecoveryCodeHash(String input, List<String> storedHashes) {
    final normalized = _normalizeRecoveryCode(input);
    if (normalized.length != 8) return -1;

    for (var i = 0; i < storedHashes.length; i++) {
      final parts = storedHashes[i].split(':');
      if (parts.length != 2) continue;
      final expected = crypto.sha256
          .convert(utf8.encode('${parts[0]}:$normalized'))
          .toString();
      if (_constantTimeEquals(expected, parts[1])) {
        return i;
      }
    }
    return -1;
  }

  static Future<SecretKey> _deriveKey(String masterKey) async {
    final hash = crypto.sha256.convert(
      utf8.encode('kaalsetu-totp-v1:$masterKey'),
    );
    return SecretKey(hash.bytes);
  }

  static String _normalizeRecoveryCode(String input) {
    return input.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  static String _base32Encode(List<int> bytes) {
    final out = StringBuffer();
    var buffer = 0;
    var bitsLeft = 0;
    for (final byte in bytes) {
      buffer = (buffer << 8) | byte;
      bitsLeft += 8;
      while (bitsLeft >= 5) {
        final index = (buffer >> (bitsLeft - 5)) & 0x1f;
        out.write(_base32Alphabet[index]);
        bitsLeft -= 5;
      }
    }
    if (bitsLeft > 0) {
      final index = (buffer << (5 - bitsLeft)) & 0x1f;
      out.write(_base32Alphabet[index]);
    }
    return out.toString();
  }

  static List<int> _base32Decode(String input) {
    final cleaned = input.toUpperCase().replaceAll('=', '').replaceAll(' ', '');
    var buffer = 0;
    var bitsLeft = 0;
    final bytes = <int>[];
    for (var i = 0; i < cleaned.length; i++) {
      final value = _base32Alphabet.indexOf(cleaned[i]);
      if (value < 0) {
        throw const FormatException('Invalid Base32 character.');
      }
      buffer = (buffer << 5) | value;
      bitsLeft += 5;
      if (bitsLeft >= 8) {
        bytes.add((buffer >> (bitsLeft - 8)) & 0xff);
        bitsLeft -= 8;
      }
    }
    return bytes;
  }
}
