-- 03_indexes_triggers.sql
-- Create performance indexes and trigger functions

-- ── 1. PERFORMANCE INDEXES  ───────────────────────────────────────────────────────────
-- Messages
CREATE INDEX IF NOT EXISTS idx_messages_user_role ON messages (role) WHERE role = "user";
CREATE INDEX IF NOT EXISTS idx_messages_assistant_role ON messages (role) WHERE role = "assistant";

-- Inbox
CREATE INDEX IF NOT EXISTS idx_inbox_source_message ON inbox (source_message_id);
CREATE INDEX IF NOT EXISTS idx_inbox_status_pending ON inbox (status) WHERE status = "pending";
CREATE INDEX IF NOT EXISTS idx_inbox_status_consolidated ON inbox (status) WHERE status = "consolidated";
CREATE INDEX IF NOT EXISTS idx_inbox_status_discarded ON inbox (status) WHERE status = "discarded";

-- Topics
CREATE UNIQUE INDEX IF NOT EXISTS idx_topics_name ON topics (name);

-- Facts
CREATE INDEX IF NOT EXISTS idx_facts_title_live ON facts (title) WHERE status = "active" AND superseded_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_facts_title_active ON facts (title) WHERE status = "active";
CREATE INDEX IF NOT EXISTS idx_facts_title_archived ON facts (title) WHERE status = "archived";

-- Episodes
CREATE INDEX IF NOT EXISTS idx_episodes_title ON episodes (title);

-- Consolidation Runs
CREATE INDEX IF NOT EXISTS idx_consolidation_runs_trigger_scheduled ON consolidation_runs (trigger) WHERE trigger = "scheduled";
CREATE INDEX IF NOT EXISTS idx_consolidation_runs_trigger_auto ON consolidation_runs (trigger) WHERE trigger = "auto";
CREATE INDEX IF NOT EXISTS idx_consolidation_runs_trigger_manual ON consolidation_runs (trigger) WHERE trigger = "manual";

-- ── 2. Tiggers ───────────────────────────────────────────────────────────
CREATE TRIGGER add_to_messages_fts AFTER INSERT ON messages BEGIN
  INSERT INTO messages_fts(role, content) VALUES (NEW.role, NEW.content);
END;

CREATE TRIGGER add_to_inbox_fts AFTER INSERT ON inbox BEGIN
  INSERT INTO inbox_fts(kind, content) VALUES (NEW.kind, NEW.content);
END;

CREATE TRIGGER add_to_facts_fts AFTER INSERT ON facts BEGIN
  INSERT INTO facts_fts(title, content) VALUES (NEW.title, NEW.content);
END;

CREATE TRIGGER add_to_topics_fts AFTER INSERT ON topics BEGIN
  INSERT INTO topics_fts(name, description) VALUES (NEW.name, NEW.description);
END;

CREATE TRIGGER add_to_episodes_fts AFTER INSERT ON episodes BEGIN
  INSERT INTO episodes_fts(title, summary) VALUES (NEW.title, NEW.summary);
END;