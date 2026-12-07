-- Trung Phan LabQC v1.0.0 — Cloudflare D1 Schema (MIT License)
CREATE TABLE IF NOT EXISTS app_state (
  id TEXT PRIMARY KEY,
  payload TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS qc_specs (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  unit TEXT NOT NULL DEFAULT '%',
  min_val REAL NOT NULL,
  max_val REAL NOT NULL,
  max_repeat_diff REAL NOT NULL DEFAULT 0.2,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS lab_analyses (
  id TEXT PRIMARY KEY,
  test_date TEXT NOT NULL,
  lot_code TEXT NOT NULL,
  spec_id TEXT NOT NULL,
  rep1 REAL NOT NULL,
  rep2 REAL NOT NULL,
  avg_val REAL NOT NULL,
  diff_val REAL NOT NULL,
  verdict TEXT NOT NULL,
  analyst TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS scale_checks (
  id TEXT PRIMARY KEY,
  check_date TEXT NOT NULL,
  equipment TEXT NOT NULL,
  std_val REAL NOT NULL,
  read_val REAL NOT NULL,
  tolerance REAL NOT NULL,
  verdict TEXT NOT NULL,
  checked_by TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS lab_chemicals (
  code TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  qty REAL NOT NULL DEFAULT 0,
  unit TEXT NOT NULL DEFAULT 'chai',
  min_qty REAL NOT NULL DEFAULT 1,
  expiry_date TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_analyses_date ON lab_analyses(test_date);
CREATE INDEX IF NOT EXISTS idx_scales_date ON scale_checks(check_date);
CREATE INDEX IF NOT EXISTS idx_chem_expiry ON lab_chemicals(expiry_date);
