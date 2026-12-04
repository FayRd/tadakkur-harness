-- 01_schema_tables.sql
-- Initialise main tables for each conversation SQLite database

-- Turn WAL mode on
PRAGMA journal_mode = WAL;
PRAGMA wal_autocheckpoint;

-- ── 1. MESSAGES TABLE ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS messages (
    id TEXT PRIMARY KEY,
    role TEXT NOT NULL,
    content TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ── 2. INBOX TABLE ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS inbox (
    id TEXT PRIMARY KEY,
    kind TEXT NOT NULL,
    content TEXT NOT NULL,
    source_message_id TEXT REFERENCES messages(id),
    status TEXT NOT NULL,
    run_id TEXT REFERENCES consolidation_runs(id),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ── 3. TOPICS TABLE ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS topics (
    id TEXT PRIMARY KEY,
    name TEXT UNIQUE NOT NULL,
    description TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archive_at DATETIME
);

-- ── 4. FACTS TABLE ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS facts (
    id TEXT PRIMARY KEY,
    version INT NOT NULL,
    topic_id TEXT REFERENCES topics(id),
    title TEXT NOT NULL,
    content JSONB DEFAULT '{}'::jsonb,
    importance SMALLINT NOT NULL,
    mention_count INT NOT NULL,
    last_mentioned_at TIMESTAMPZ NOT NULL,
    source_message_ids JSONB DEFAULT '[]'::jsonb,
    superseded_at DATETIME,
    status TEXT NOT NULL,
);

-- ── 5. EPISODES TABLE ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS episodes (
    id TEXT PRIMARY KEY,
    version INT NOT NULL,
    ts_start DATETIME NOT NULL,
    ts_end DATETIME,
    title TEXT NOT NULL,
    summary TEXT NOT NULL,
    entities JSONB DEFAULT '[]'::jsonb,
    source_message_ids JSONB DEFAULT '[]'::jsonb,
    importance SMALLINT NOT NULL
);

-- ── 6. CONSOLIDATION_RUNS TABLE ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS consolidation_runs (
    id TEXT PRIMARY KEY,
    started_at DATETIME NOT NULL,
    finished_at DATETIME,
    trigger TEXT NOT NULL,
    status TEXT NOT NULL,
    ops JSONB DEFAULT '{}'::jsonb
);



