-- Example records for development anthropology research workflows.
-- All examples are synthetic teaching records.

INSERT INTO source (
    source_id,
    title,
    creator,
    year,
    source_type,
    publication_or_context,
    citation,
    ethical_status
) VALUES
('SRC_SYNTH_001', 'Synthetic Development Teaching Dataset', 'Content Catalyst LLC', '2026', 'synthetic_teaching_corpus', 'Article teaching example', 'Synthetic teaching dataset created for repository demonstration.', 'synthetic');

INSERT INTO development_project (
    project_id,
    project_label,
    project_type,
    institution_label,
    location_note,
    time_period,
    stated_goal,
    synthetic_flag,
    ethical_note
) VALUES
('P001', 'Synthetic Road Access Project', 'infrastructure', 'Synthetic Development Agency', 'No real location; teaching example', '2026', 'Improve market access', 'synthetic', 'Synthetic project only.');

INSERT INTO intervention_record (
    intervention_id,
    project_id,
    intervention_type,
    official_category,
    target_population_category,
    stated_outcome,
    observed_or_reported_effect,
    policy_practice_gap_flag,
    sensitivity_flag
) VALUES
('I001', 'P001', 'road_building', 'mobility', 'rural producers', 'increase market access', 'also changes land values and mobility patterns', 'possible', 'none');

INSERT INTO migration_record (
    migration_id,
    source_id,
    origin_note,
    destination_note,
    migration_type,
    remittance_flag,
    household_effect_note,
    sensitivity_flag
) VALUES
('M001', 'SRC_SYNTH_001', 'synthetic rural origin', 'synthetic city destination', 'labor_migration', 'yes', 'supports education expenses while shifting care burden', 'none');

INSERT INTO infrastructure_case (
    infrastructure_id,
    project_id,
    infrastructure_type,
    location_note,
    stated_purpose,
    lived_effect_note,
    environmental_effect_note,
    sensitivity_flag
) VALUES
('INF001', 'P001', 'road', 'synthetic corridor', 'connect producers to market', 'increases travel and outside access', 'possible land-use change', 'none');
