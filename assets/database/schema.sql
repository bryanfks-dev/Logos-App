CREATE TABLE IF NOT EXISTS gatherings (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    color_hex TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_gatherings_deleted_at ON gatherings(deleted_at);

CREATE TABLE IF NOT EXISTS sermon_series (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_sermon_series_deleted_at ON sermon_series(deleted_at);

CREATE TABLE IF NOT EXISTS preachers (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    church_name TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_preachers_deleted_at ON preachers(deleted_at);

CREATE TABLE IF NOT EXISTS tags (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_tags_name ON tags(name);

CREATE TABLE IF NOT EXISTS sermon_notes (
    id TEXT PRIMARY KEY,
    gathering_id TEXT REFERENCES gatherings(id) ON DELETE SET NULL,
    series_id TEXT REFERENCES sermon_series(id) ON DELETE SET NULL,
    preacher_id TEXT REFERENCES preachers(id) ON DELETE SET NULL,
    title TEXT NOT NULL,
    sermon_date TIMESTAMP NOT NULL,
    file_path TEXT,
    content_hash TEXT,
    plain_text TEXT,
    version INTEGER NOT NULL DEFAULT 1,
    sync_status TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_sermon_notes_gathering_id ON sermon_notes(gathering_id);
CREATE INDEX IF NOT EXISTS idx_sermon_notes_series_id ON sermon_notes(series_id);
CREATE INDEX IF NOT EXISTS idx_sermon_notes_preacher_id ON sermon_notes(preacher_id);
CREATE INDEX IF NOT EXISTS idx_sermon_notes_deleted_at ON sermon_notes(deleted_at);

CREATE TABLE IF NOT EXISTS note_tags (
    note_id TEXT NOT NULL REFERENCES sermon_notes(id) ON DELETE CASCADE,
    tag_id TEXT NOT NULL REFERENCES tags(id) ON DELETE CASCADE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (note_id, tag_id)
);

CREATE INDEX IF NOT EXISTS idx_note_tags_tag_id ON note_tags(tag_id);

CREATE TABLE IF NOT EXISTS note_verses (
    id TEXT PRIMARY KEY,
    note_id TEXT NOT NULL REFERENCES sermon_notes(id) ON DELETE CASCADE,
    translation TEXT NOT NULL,
    book_id INTEGER NOT NULL,
    chapter INTEGER NOT NULL,
    verse_start INTEGER NOT NULL,
    verse_end INTEGER,
    display_ref TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_note_verses_note_id ON note_verses(note_id);

CREATE TABLE IF NOT EXISTS notes_fts (
    note_id TEXT PRIMARY KEY REFERENCES sermon_notes(id) ON DELETE CASCADE,
    title TEXT,
    preacher_name TEXT,
    plain_text TEXT
);

CREATE TABLE IF NOT EXISTS bible_verses (
    id TEXT PRIMARY KEY,
    translation TEXT NOT NULL,
    book_id INTEGER NOT NULL,
    book_name TEXT NOT NULL,
    chapter INTEGER NOT NULL,
    verse INTEGER NOT NULL,
    text TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_bible_verses_ref ON bible_verses(translation, book_id, chapter, verse);

CREATE TABLE IF NOT EXISTS bible_fts (
    verse_id TEXT PRIMARY KEY REFERENCES bible_verses(id) ON DELETE CASCADE,
    translation TEXT NOT NULL,
    display_ref TEXT NOT NULL,
    text TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS sync_outboxes (
    id TEXT PRIMARY KEY,
    entity_type TEXT NOT NULL,
    entity_id TEXT NOT NULL,
    operation TEXT NOT NULL,
    queued_at TIMESTAMP NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_sync_outbox_queue ON sync_outboxes(entity_type, queued_at);

CREATE TABLE IF NOT EXISTS note_attachments (
    id TEXT PRIMARY KEY,
    note_id TEXT NOT NULL REFERENCES sermon_notes(id) ON DELETE CASCADE,
    file_name TEXT NOT NULL,
    mime_type TEXT NOT NULL,
    file_size INTEGER NOT NULL,
    storage_path TEXT NOT NULL,
    checksum_sha256 TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'stored' CHECK (status IN ('stored', 'processing', 'uploaded')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_note_attachments_note_id ON note_attachments(note_id);
CREATE INDEX IF NOT EXISTS idx_note_attachments_updated_at ON note_attachments(updated_at);

CREATE TABLE IF NOT EXISTS sermon_note_drafts (
    id TEXT PRIMARY KEY,
    note_id TEXT REFERENCES sermon_notes(id) ON DELETE CASCADE,
    gathering_id TEXT REFERENCES gatherings(id) ON DELETE SET NULL,
    series_id TEXT REFERENCES sermon_series(id) ON DELETE SET NULL,
    preacher_id TEXT REFERENCES preachers(id) ON DELETE SET NULL,
    title TEXT NOT NULL DEFAULT '',
    sermon_date TIMESTAMP,
    content_json TEXT NOT NULL DEFAULT '',
    plain_text TEXT NOT NULL DEFAULT '',
    tags TEXT NOT NULL DEFAULT '[]',
    verses TEXT NOT NULL DEFAULT '[]',
    last_saved_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_sermon_note_drafts_note_id ON sermon_note_drafts(note_id);
CREATE INDEX IF NOT EXISTS idx_sermon_note_drafts_last_saved_at ON sermon_note_drafts(last_saved_at);
