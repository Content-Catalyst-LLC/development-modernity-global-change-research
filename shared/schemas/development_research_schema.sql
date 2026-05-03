-- Development, Modernity, and Global Change Research Schema
-- For synthetic teaching data, source metadata, development projects, institutions, interventions, migration records, infrastructure cases, and interpretive memos.

CREATE TABLE IF NOT EXISTS source (
    source_id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    creator TEXT,
    year TEXT,
    source_type TEXT NOT NULL,
    publication_or_context TEXT,
    url TEXT,
    citation TEXT,
    access_notes TEXT,
    ethical_status TEXT DEFAULT 'public_or_synthetic'
);

CREATE TABLE IF NOT EXISTS development_project (
    project_id TEXT PRIMARY KEY,
    project_label TEXT NOT NULL,
    project_type TEXT,
    institution_label TEXT,
    location_note TEXT,
    time_period TEXT,
    stated_goal TEXT,
    synthetic_flag TEXT DEFAULT 'synthetic',
    ethical_note TEXT
);

CREATE TABLE IF NOT EXISTS intervention_record (
    intervention_id TEXT PRIMARY KEY,
    project_id TEXT NOT NULL,
    intervention_type TEXT NOT NULL,
    official_category TEXT,
    target_population_category TEXT,
    stated_outcome TEXT,
    observed_or_reported_effect TEXT,
    policy_practice_gap_flag TEXT DEFAULT 'unknown',
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (project_id) REFERENCES development_project(project_id)
);

CREATE TABLE IF NOT EXISTS migration_record (
    migration_id TEXT PRIMARY KEY,
    source_id TEXT,
    origin_note TEXT,
    destination_note TEXT,
    migration_type TEXT,
    remittance_flag TEXT,
    household_effect_note TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (source_id) REFERENCES source(source_id)
);

CREATE TABLE IF NOT EXISTS infrastructure_case (
    infrastructure_id TEXT PRIMARY KEY,
    project_id TEXT,
    infrastructure_type TEXT,
    location_note TEXT,
    stated_purpose TEXT,
    lived_effect_note TEXT,
    environmental_effect_note TEXT,
    sensitivity_flag TEXT DEFAULT 'none',
    FOREIGN KEY (project_id) REFERENCES development_project(project_id)
);

CREATE TABLE IF NOT EXISTS interpretive_memo (
    memo_id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_id TEXT,
    project_id TEXT,
    memo_title TEXT NOT NULL,
    memo_text TEXT NOT NULL,
    ethical_note TEXT,
    related_article_slug TEXT,
    created_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (source_id) REFERENCES source(source_id),
    FOREIGN KEY (project_id) REFERENCES development_project(project_id)
);
