BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "cosmetic_item" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "type" text NOT NULL,
    "costPoints" bigint NOT NULL,
    "rarity" text NOT NULL,
    "visualKey" text NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "cosmetic_item_slug_unique_idx" ON "cosmetic_item" USING btree ("slug");
CREATE INDEX "cosmetic_item_type_idx" ON "cosmetic_item" USING btree ("type", "isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_appearance" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "avatarKey" text NOT NULL,
    "frameKey" text NOT NULL,
    "titleKey" text NOT NULL,
    "markerKey" text NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_appearance_user_unique_idx" ON "user_appearance" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_cosmetic" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "cosmeticItemId" bigint NOT NULL,
    "pricePaid" bigint NOT NULL,
    "purchasedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_cosmetic_user_item_unique_idx" ON "user_cosmetic" USING btree ("userId", "cosmeticItemId");
CREATE INDEX "user_cosmetic_user_idx" ON "user_cosmetic" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_two_factor" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "encryptedSecret" text,
    "pendingEncryptedSecret" text,
    "recoveryCodeHashes" json,
    "isEnabled" boolean NOT NULL DEFAULT false,
    "enabledAt" timestamp without time zone,
    "failedAttempts" bigint NOT NULL DEFAULT 0,
    "lockedUntil" timestamp without time zone,
    "lastUsedTimeStep" bigint
);

-- Indexes
CREATE UNIQUE INDEX "user_two_factor_user_unique_idx" ON "user_two_factor" USING btree ("userId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_cosmetic"
    ADD CONSTRAINT "user_cosmetic_fk_0"
    FOREIGN KEY("cosmeticItemId")
    REFERENCES "cosmetic_item"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kall_setu
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kall_setu', '20261225022603727-shop-leaderboard-2fa', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225022603727-shop-leaderboard-2fa', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
