BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "heritage_place" ADD COLUMN "historicalImageUrl" text;
ALTER TABLE "heritage_place" ADD COLUMN "historicalImageCaption" text;
ALTER TABLE "heritage_place" ADD COLUMN "historicalImageSource" text;

--
-- MIGRATION VERSION FOR kall_setu
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kall_setu', '20261225024822127-historical-photos', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225024822127-historical-photos', "timestamp" = now();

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
