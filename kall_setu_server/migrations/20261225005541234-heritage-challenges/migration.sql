BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "challenge_completion" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid NOT NULL,
    "challengeId" bigint NOT NULL,
    "completedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "awardedPoints" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "challenge_completion_user_challenge_unique_idx" ON "challenge_completion" USING btree ("userId", "challengeId");
CREATE INDEX "challenge_completion_user_idx" ON "challenge_completion" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "heritage_challenge" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "heritagePlaceId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "question" text NOT NULL,
    "options" json NOT NULL,
    "correctAnswer" text,
    "pointsReward" bigint NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "heritage_challenge_slug_unique_idx" ON "heritage_challenge" USING btree ("slug");
CREATE INDEX "heritage_challenge_place_idx" ON "heritage_challenge" USING btree ("heritagePlaceId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "challenge_completion"
    ADD CONSTRAINT "challenge_completion_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "heritage_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "heritage_challenge"
    ADD CONSTRAINT "heritage_challenge_fk_0"
    FOREIGN KEY("heritagePlaceId")
    REFERENCES "heritage_place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR kall_setu
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kall_setu', '20261225005541234-heritage-challenges', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225005541234-heritage-challenges', "timestamp" = now();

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
