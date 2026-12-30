
CREATE DATABASE IF NOT EXISTS healthcare_analytics;

USE healthcare_analytics;

-- 1. Create Patients Table
CREATE TABLE IF NOT EXISTS patients (
    patient_id VARCHAR(36) PRIMARY KEY,
    birth_date DATE,
    death_date DATE,
    gender VARCHAR(20),
    race VARCHAR(100),
    ethnicity VARCHAR(100),
    marital_status VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(100),
    healthcare_expenses DECIMAL(12,2),
    healthcare_coverage DECIMAL(12,2)
);

-- 2. Create Encounters Table
CREATE TABLE IF NOT EXISTS encounters (
    encounter_id VARCHAR(36) PRIMARY KEY,
    patient_id VARCHAR(36),
    start_date DATETIME,
    stop_date DATETIME,
    organization_id VARCHAR(36),
    provider_id VARCHAR(36),
    payer_id VARCHAR(36),
    encounter_class VARCHAR(50),
    encounter_code VARCHAR(30),
    description TEXT,
    base_encounter_cost DECIMAL(12,2),
    total_claim_cost DECIMAL(12,2),
    payer_coverage DECIMAL(12,2),
    reason_code VARCHAR(30),
    reason_description TEXT,
    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id)
);

-- 3. Create Conditions Table
CREATE TABLE IF NOT EXISTS conditions (
    condition_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(36),
    encounter_id VARCHAR(36),
    start_date DATE,
    stop_date DATE,
    condition_code VARCHAR(30),
    description TEXT,
    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),
    FOREIGN KEY (encounter_id)
        REFERENCES encounters(encounter_id)
);
