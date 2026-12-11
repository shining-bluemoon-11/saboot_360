
-- Enable foreign key checking
PRAGMA foreign_keys = ON;

-- 1. CASES TABLE
CREATE TABLE IF NOT EXISTS cases (
    case_id TEXT PRIMARY KEY,
    case_title TEXT NOT NULL,
    description TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    investigator_id TEXT
);

-- 2. EVIDENCE TABLE
CREATE TABLE IF NOT EXISTS evidence (
    evidence_id TEXT PRIMARY KEY,
    case_id TEXT NOT NULL,
    evidence_type TEXT NOT NULL,
    description TEXT,
    file_name TEXT,
    file_path TEXT NOT NULL,
    collected_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by TEXT,
    sha256_hash TEXT,
    blockchain_tx_reference TEXT,
    verification_status TEXT NOT NULL DEFAULT 'Pending'
        CHECK (verification_status IN
        ('Pending', 'Verified', 'Mismatch')),

    FOREIGN KEY (case_id)
        REFERENCES cases(case_id)
        ON DELETE RESTRICT
);

-- 3. DETECTIONS TABLE
CREATE TABLE IF NOT EXISTS detections (
    detection_id INTEGER PRIMARY KEY AUTOINCREMENT,
    evidence_id TEXT NOT NULL,
    image_id TEXT NOT NULL,
    class_name TEXT NOT NULL,
    confidence REAL NOT NULL
        CHECK (confidence >= 0 AND confidence <= 1),
    x_min REAL NOT NULL,
    y_min REAL NOT NULL,
    x_max REAL NOT NULL,
    y_max REAL NOT NULL,
    image_width INTEGER,
    image_height INTEGER,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (evidence_id)
        REFERENCES evidence(evidence_id)
        ON DELETE RESTRICT,

    CHECK (x_max >= x_min),
    CHECK (y_max >= y_min)
);

-- 4. AUDIT EVENTS TABLE
CREATE TABLE IF NOT EXISTS audit_events (
    audit_id INTEGER PRIMARY KEY AUTOINCREMENT,
    case_id TEXT,
    evidence_id TEXT,
    event_type TEXT NOT NULL,
    event_details TEXT,
    actor_id TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (case_id)
        REFERENCES cases(case_id),

    FOREIGN KEY (evidence_id)
        REFERENCES evidence(evidence_id)
);

-- Useful indexes for faster retrieval
CREATE INDEX IF NOT EXISTS idx_evidence_case
ON evidence(case_id);

CREATE INDEX IF NOT EXISTS idx_detections_evidence
ON detections(evidence_id);

CREATE INDEX IF NOT EXISTS idx_audit_evidence
ON audit_events(evidence_id);
