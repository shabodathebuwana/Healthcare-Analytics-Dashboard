
USE healthcare_analytics;

-- =====================================================
-- 1. DATABASE OVERVIEW
-- =====================================================

SELECT
    (SELECT COUNT(*) FROM patients) AS total_patients,
    (SELECT COUNT(*) FROM encounters) AS total_encounters,
    (SELECT COUNT(*) FROM conditions) AS total_conditions;


-- =====================================================
-- 2. ENCOUNTER DISTRIBUTION BY CLASS
-- =====================================================

SELECT
    encounter_class,
    COUNT(*) AS total_encounters
FROM encounters
GROUP BY encounter_class
ORDER BY total_encounters DESC;


-- =====================================================
-- 3. ANNUAL HEALTHCARE ENCOUNTER TRENDS
-- =====================================================

SELECT
    YEAR(start_date) AS encounter_year,
    COUNT(*) AS total_encounters,
    COUNT(DISTINCT patient_id) AS unique_patients
FROM encounters
WHERE YEAR(start_date) BETWEEN 2000 AND 2020
GROUP BY YEAR(start_date)
ORDER BY encounter_year;


-- =====================================================
-- 4. PATIENT DISTRIBUTION BY GENDER
-- =====================================================

SELECT
    gender,
    COUNT(*) AS total_patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM patients), 2
    ) AS percentage
FROM patients
GROUP BY gender;


-- =====================================================
-- 5. PATIENT DISTRIBUTION BY MARITAL STATUS
-- =====================================================

SELECT
    marital_status,
    COUNT(*) AS total_patients
FROM patients
GROUP BY marital_status
ORDER BY total_patients DESC;


-- =====================================================
-- 6. PATIENT DISTRIBUTION BY CITY
-- =====================================================

SELECT
    city,
    COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC
LIMIT 10;


-- =====================================================
-- 7. TOP 10 MOST COMMON HEALTH CONDITIONS
-- =====================================================

SELECT
    description AS condition_name,
    COUNT(*) AS condition_count,
    COUNT(DISTINCT patient_id) AS unique_patients
FROM conditions
GROUP BY description
ORDER BY condition_count DESC
LIMIT 10;


-- =====================================================
-- 8. TOTAL CLAIM COST BY ENCOUNTER TYPE
-- =====================================================

SELECT
    encounter_class,
    ROUND(SUM(total_claim_cost), 2) AS total_claim_cost
FROM encounters
GROUP BY encounter_class
ORDER BY total_claim_cost DESC;


-- =====================================================
-- 9. PAYER COVERAGE BY ENCOUNTER TYPE
-- =====================================================

SELECT
    encounter_class,
    ROUND(SUM(payer_coverage), 2) AS total_payer_coverage
FROM encounters
GROUP BY encounter_class
ORDER BY total_payer_coverage DESC;


-- =====================================================
-- 10. OVERALL PAYER COVERAGE ANALYSIS
-- =====================================================

SELECT
    ROUND(SUM(total_claim_cost), 2) AS total_claim_cost,
    ROUND(SUM(payer_coverage), 2) AS total_payer_coverage,
    ROUND(
        SUM(payer_coverage) * 100.0 /
        NULLIF(SUM(total_claim_cost), 0), 2
    ) AS payer_coverage_percentage,
    ROUND(
        SUM(total_claim_cost - payer_coverage), 2
    ) AS remaining_cost
FROM encounters;


-- =====================================================
-- 11. REMAINING COST BY ENCOUNTER TYPE
-- =====================================================

SELECT
    encounter_class,
    ROUND(
        SUM(total_claim_cost - payer_coverage), 2
    ) AS remaining_cost
FROM encounters
GROUP BY encounter_class
ORDER BY remaining_cost DESC;


-- =====================================================
-- 12. ZERO PAYER COVERAGE ANALYSIS
-- =====================================================

SELECT
    encounter_class,
    COUNT(*) AS total_encounters,
    SUM(
        CASE
            WHEN payer_coverage = 0 THEN 1
            ELSE 0
        END
    ) AS zero_coverage_encounters,
    ROUND(
        SUM(
            CASE
                WHEN payer_coverage = 0 THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS zero_coverage_percentage
FROM encounters
GROUP BY encounter_class
ORDER BY zero_coverage_encounters DESC;


-- =====================================================
-- 13. TOP 10 PAYERS BY COVERAGE
-- =====================================================

SELECT
    payer_id,
    ROUND(SUM(payer_coverage), 2)
        AS total_payer_coverage,
    ROUND(
        SUM(payer_coverage) * 100.0 /
        NULLIF(SUM(total_claim_cost), 0), 2
    ) AS coverage_percentage
FROM encounters
GROUP BY payer_id
ORDER BY total_payer_coverage DESC
LIMIT 10;


-- =====================================================
-- 14. ENCOUNTER DURATION ANALYSIS
-- =====================================================

SELECT
    encounter_class,
    ROUND(
        AVG(
            TIMESTAMPDIFF(
                HOUR, start_date, stop_date
            )
        ), 2
    ) AS average_duration_hours,
    MAX(
        TIMESTAMPDIFF(
            HOUR, start_date, stop_date
        )
    ) AS maximum_duration_hours
FROM encounters
WHERE stop_date IS NOT NULL
  AND stop_date >= start_date
GROUP BY encounter_class;


-- =====================================================
-- 15. FINANCIAL DATA VALIDATION
-- =====================================================

SELECT
    COUNT(*) AS total_encounters,

    SUM(
        CASE WHEN payer_coverage < 0
        THEN 1 ELSE 0 END
    ) AS negative_coverage_records,

    SUM(
        CASE WHEN payer_coverage > total_claim_cost
        THEN 1 ELSE 0 END
    ) AS coverage_above_claim_cost,

    SUM(
        CASE WHEN payer_coverage IS NULL
        THEN 1 ELSE 0 END
    ) AS missing_coverage_records

FROM encounters;
