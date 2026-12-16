BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "optimization_insights" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint,
    "title" text NOT NULL,
    "summary" text NOT NULL,
    "recommendation" text NOT NULL,
    "category" text NOT NULL,
    "severity" text NOT NULL,
    "estimatedSavingsTokens" bigint NOT NULL,
    "estimatedSavingsUsd" double precision NOT NULL,
    "source" text NOT NULL,
    "isSampleData" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "insight_project_created_idx" ON "optimization_insights" USING btree ("projectId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "projects" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "description" text,
    "defaultProvider" text NOT NULL,
    "monthlyBudgetUsd" double precision,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "project_slug_idx" ON "projects" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "usage_events" (
    "id" bigserial PRIMARY KEY,
    "projectId" bigint NOT NULL,
    "sessionKey" text,
    "provider" text NOT NULL,
    "model" text NOT NULL,
    "sourceTool" text NOT NULL,
    "inputTokens" bigint NOT NULL,
    "outputTokens" bigint NOT NULL,
    "contextTokens" bigint NOT NULL,
    "totalTokens" bigint NOT NULL,
    "estimatedCostUsd" double precision NOT NULL,
    "promptHash" text,
    "promptPreview" text,
    "wasteScore" double precision NOT NULL,
    "wasteFlags" json NOT NULL,
    "isSampleData" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "usage_event_project_created_idx" ON "usage_events" USING btree ("projectId", "createdAt");
CREATE INDEX "usage_event_created_idx" ON "usage_events" USING btree ("createdAt");
CREATE INDEX "usage_event_prompt_hash_idx" ON "usage_events" USING btree ("projectId", "promptHash");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "optimization_insights"
    ADD CONSTRAINT "optimization_insights_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "projects"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "usage_events"
    ADD CONSTRAINT "usage_events_fk_0"
    FOREIGN KEY("projectId")
    REFERENCES "projects"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR token_meter
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('token_meter', '20261216165115797', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216165115797', "timestamp" = now();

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
