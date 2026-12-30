
USE healthcare_analytics;

-- =====================================================
-- 1. PATIENT ENCOUNTER ANALYSIS VIEW
-- =====================================================

CREATE OR REPLACE VIEW vw_patient_encounter_analysis AS
SELECT
    e.encounter_id,
    e.patient_id,
    p.gender,
    p.birth_date,
    p.race,
    p.ethnicity,
    p.marital_status,
    p.city,
    p.state,
    e.start_date,
    e.stop_date,
    e.encounter_class,
    e.description AS encounter_description,
    e.total_claim_cost,
    e.payer_coverage,
    (e.total_claim_cost - e.payer_coverage)
        AS remaining_cost
FROM encounters e
INNER JOIN patients p
    ON e.patient_id = p.patient_id;


-- =====================================================
-- 2. CONDITION ANALYSIS VIEW
-- =====================================================

CREATE OR REPLACE VIEW vw_condition_analysis AS
SELECT
    c.condition_id,
    c.patient_id,
    c.encounter_id,
    c.start_date AS condition_start_date,
    c.stop_date AS condition_stop_date,
    c.condition_code,
    c.description AS condition_name,
    p.gender,
    p.race,
    p.ethnicity,
    p.city,
    p.marital_status,
    e.encounter_class,
    e.total_claim_cost,
    e.payer_coverage
FROM conditions c
INNER JOIN patients p
    ON c.patient_id = p.patient_id
LEFT JOIN encounters e
    ON c.encounter_id = e.encounter_id;


-- =====================================================
-- 3. ANNUAL ENCOUNTER SUMMARY VIEW
-- =====================================================

CREATE OR REPLACE VIEW vw_annual_encounter_summary AS
SELECT
    YEAR(start_date) AS encounter_year,
    COUNT(*) AS total_encounters,
    COUNT(DISTINCT patient_id) AS unique_patients,
    COUNT(DISTINCT encounter_class) AS encounter_types,
    ROUND(SUM(total_claim_cost), 2)
        AS total_claim_cost,
    ROUND(SUM(payer_coverage), 2)
        AS total_payer_coverage,
    ROUND(
        SUM(payer_coverage) * 100.0 /
        NULLIF(SUM(total_claim_cost), 0), 2
    ) AS coverage_percentage
FROM encounters
GROUP BY YEAR(start_date);


-- =====================================================
-- 4. VERIFY CREATED VIEWS
-- =====================================================

SHOW FULL TABLES
WHERE Table_type = 'VIEW';
