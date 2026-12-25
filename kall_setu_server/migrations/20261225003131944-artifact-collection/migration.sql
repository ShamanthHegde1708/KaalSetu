BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "artifact" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "heritagePlaceId" bigint NOT NULL,
    "rarity" text NOT NULL,
    "pointsReward" bigint NOT NULL,
    "symbolKey" text NOT NULL,
    "imageUrl" text,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "artifact_slug_unique_idx" ON "artifact" USING btree ("slug");
CREATE UNIQUE INDEX "artifact_place_unique_idx" ON "artifact" USING btree ("heritagePlaceId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_collection" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "artifactId" bigint NOT NULL,
    "heritagePlaceId" bigint NOT NULL,
    "collectedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_collection_user_artifact_unique_idx" ON "user_collection" USING btree ("userId", "artifactId");
CREATE INDEX "user_collection_user_idx" ON "user_collection" USING btree ("userId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "artifact"
    ADD CONSTRAINT "artifact_fk_0"
    FOREIGN KEY("heritagePlaceId")
    REFERENCES "heritage_place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_collection"
    ADD CONSTRAINT "user_collection_fk_0"
    FOREIGN KEY("artifactId")
    REFERENCES "artifact"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_collection"
    ADD CONSTRAINT "user_collection_fk_1"
    FOREIGN KEY("heritagePlaceId")
    REFERENCES "heritage_place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kall_setu
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kall_setu', '20261225003131944-artifact-collection', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225003131944-artifact-collection', "timestamp" = now();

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
