BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_discovery" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "heritagePlaceId" bigint NOT NULL,
    "discoveredAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "discoveryMethod" text NOT NULL,
    "awardedPoints" bigint NOT NULL,
    "artifactId" bigint
);

-- Indexes
CREATE UNIQUE INDEX "user_discovery_user_place_unique_idx" ON "user_discovery" USING btree ("userId", "heritagePlaceId");
CREATE INDEX "user_discovery_user_idx" ON "user_discovery" USING btree ("userId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_discovery"
    ADD CONSTRAINT "user_discovery_fk_0"
    FOREIGN KEY("heritagePlaceId")
    REFERENCES "heritage_place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kall_setu
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kall_setu', '20261225001956678-user-discovery', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225001956678-user-discovery', "timestamp" = now();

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
