-- 02_virtual_tables.sql
-- Virtual tables used for FTS5

CREATE VIRTUAL TABLE messages_fts USING FTS5(role, content);
CREATE VIRTUAL TABLE inbox_fts USING FTS5(kind, content);
CREATE VIRTUAL TABLE facts_fts USING FTS5(title, content);
CREATE VIRTUAL TABLE topics_fts USING FTS5(name, description);
CREATE VIRTUAL TABLE episodes_fts USING FTS5(title, summary);