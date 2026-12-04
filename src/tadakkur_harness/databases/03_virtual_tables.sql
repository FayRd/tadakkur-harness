-- 03_virtual_tables.sql
-- Virtual tables used for FTS5

CREATE VIRTUAL TABLE v_messages USING FTS5(role, content);
CREATE VIRTUAL TABLE v_inbox USING FTS5(kind, content);
CREATE VIRTUAL TABLE v_facts USING FTS5(title, content);
CREATE VIRTUAL TABLE v_topics USING FTS5(name, description);
CREATE VIRTUAL TABLE  v_episodes USING FTS5(title, summary);