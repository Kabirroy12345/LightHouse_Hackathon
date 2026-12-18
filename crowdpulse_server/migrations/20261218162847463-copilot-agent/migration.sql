BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "crowd_copilot_log" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "goalPrompt" text NOT NULL,
    "observedSummary" text NOT NULL,
    "toolsUsed" text NOT NULL,
    "reasoning" text NOT NULL,
    "actionType" text NOT NULL,
    "generatedPrompt" text,
    "voiceCue" text,
    "provider" text NOT NULL,
    "autoExecuted" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "crowd_copilot_room_idx" ON "crowd_copilot_log" USING btree ("roomId", "createdAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "crowd_copilot_log"
    ADD CONSTRAINT "crowd_copilot_log_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "crowd_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR crowdpulse
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crowdpulse', '20261218162847463-copilot-agent', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261218162847463-copilot-agent', "timestamp" = now();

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
