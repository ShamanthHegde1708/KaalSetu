import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kall_setu_client/kall_setu_client.dart';

import '../client.dart';

/// Exposes the initialized Serverpod RPC client through Riverpod.
final serverpodClientProvider = Provider<Client>((ref) => client);
