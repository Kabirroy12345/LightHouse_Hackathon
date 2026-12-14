BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crowd_participant" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "displayName" text NOT NULL,
    "colorHex" text NOT NULL,
    "userId" text,
    "joinToken" text,
    "score" bigint NOT NULL DEFAULT 0,
    "pulseCount" bigint NOT NULL DEFAULT 0,
    "isHost" boolean NOT NULL DEFAULT false,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "crowd_participant_room_idx" ON "crowd_participant" USING btree ("roomId");
CREATE UNIQUE INDEX "crowd_participant_token_idx" ON "crowd_participant" USING btree ("joinToken");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crowd_pulse_mark" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "participantName" text NOT NULL,
    "colorHex" text NOT NULL,
    "kind" text NOT NULL DEFAULT 'ripple'::text,
    "x" double precision NOT NULL,
    "y" double precision NOT NULL,
    "endX" double precision,
    "endY" double precision,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "crowd_pulse_room_idx" ON "crowd_pulse_mark" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crowd_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "hostUserId" text,
    "hostName" text NOT NULL,
    "activeMode" text NOT NULL DEFAULT 'canvas'::text,
    "energyScore" bigint NOT NULL DEFAULT 0,
    "isActive" boolean NOT NULL DEFAULT true,
    "voiceLanguage" text NOT NULL DEFAULT 'en-IN'::text,
    "voiceName" text NOT NULL DEFAULT 'Shivani'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "crowd_room_code_idx" ON "crowd_room" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crowd_round" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "prompt" text NOT NULL,
    "roundType" text NOT NULL DEFAULT 'quiz'::text,
    "optionsJson" text NOT NULL,
    "correctOptionIndex" bigint,
    "status" text NOT NULL DEFAULT 'active'::text,
    "durationSeconds" bigint NOT NULL DEFAULT 20,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endsAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "crowd_round_room_idx" ON "crowd_round" USING btree ("roomId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crowd_round_vote" (
    "id" bigserial PRIMARY KEY,
    "roundId" bigint NOT NULL,
    "participantId" bigint NOT NULL,
    "optionIndex" bigint NOT NULL,
    "pointsAwarded" bigint NOT NULL DEFAULT 0,
    "votedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "crowd_vote_unique_idx" ON "crowd_round_vote" USING btree ("roundId", "participantId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "crowd_participant"
    ADD CONSTRAINT "crowd_participant_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "crowd_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "crowd_pulse_mark"
    ADD CONSTRAINT "crowd_pulse_mark_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "crowd_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "crowd_pulse_mark"
    ADD CONSTRAINT "crowd_pulse_mark_fk_1"
    FOREIGN KEY("participantId")
    REFERENCES "crowd_participant"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "crowd_round"
    ADD CONSTRAINT "crowd_round_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "crowd_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "crowd_round_vote"
    ADD CONSTRAINT "crowd_round_vote_fk_0"
    FOREIGN KEY("roundId")
    REFERENCES "crowd_round"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "crowd_round_vote"
    ADD CONSTRAINT "crowd_round_vote_fk_1"
    FOREIGN KEY("participantId")
    REFERENCES "crowd_participant"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR crowdpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crowdpulse', '20261214055224032-crowdpulse-initial', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261214055224032-crowdpulse-initial', "timestamp" = now();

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
