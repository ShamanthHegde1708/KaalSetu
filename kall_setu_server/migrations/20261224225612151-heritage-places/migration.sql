BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "heritage_place" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "historicalStory" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "discoveryRadiusMeters" double precision NOT NULL,
    "imageUrl" text,
    "category" text NOT NULL,
    "region" text NOT NULL,
    "era" text,
    "sourceTitle" text NOT NULL,
    "sourceUrl" text NOT NULL,
    "isPublished" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "heritage_place_slug_unique_idx" ON "heritage_place" USING btree ("slug");
CREATE INDEX "heritage_place_published_region_idx" ON "heritage_place" USING btree ("isPublished", "region");
CREATE INDEX "heritage_place_published_category_idx" ON "heritage_place" USING btree ("isPublished", "category");


--
-- MIGRATION VERSION FOR kall_setu
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kall_setu', '20261224225612151-heritage-places', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224225612151-heritage-places', "timestamp" = now();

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
