
CREATE DATABASE IF NOT EXISTS medfinder;
USE medfinder;

-- Administrator details
CREATE TABLE IF NOT EXISTS admindata (
    admname VARCHAR(25) DEFAULT NULL,
    address VARCHAR(50) DEFAULT NULL,
    contact BIGINT DEFAULT NULL,
    email VARCHAR(30) NOT NULL,
    PRIMARY KEY (email)
);

-- Login details
CREATE TABLE IF NOT EXISTS logindata (
    email VARCHAR(30) NOT NULL,
    password VARCHAR(30) DEFAULT NULL,
    usertype VARCHAR(30) DEFAULT NULL,
    PRIMARY KEY (email)
);

-- Pharmacy details
CREATE TABLE IF NOT EXISTS medicaldata (
    store_name VARCHAR(30) DEFAULT NULL,
    owner_name VARCHAR(30) DEFAULT NULL,
    license_no VARCHAR(30) DEFAULT NULL,
    address VARCHAR(30) DEFAULT NULL,
    contact BIGINT DEFAULT NULL,
    email VARCHAR(20) NOT NULL,
    PRIMARY KEY (email)
);

-- Medicine inventory
CREATE TABLE IF NOT EXISTS medicine_data (
    medicine_id INT NOT NULL AUTO_INCREMENT,
    med_name VARCHAR(30) DEFAULT NULL,
    med_type VARCHAR(30) DEFAULT NULL,
    company VARCHAR(30) DEFAULT NULL,
    med_lno VARCHAR(30) DEFAULT NULL,
    details VARCHAR(100) DEFAULT NULL,
    unit_price DOUBLE DEFAULT NULL,
    email_of_medical VARCHAR(30) DEFAULT NULL,
    PRIMARY KEY (medicine_id),
    KEY idx_med_name (med_name),
    KEY idx_email_of_medical (email_of_medical)
);

-- View combining medicine and pharmacy information
CREATE OR REPLACE VIEW medicine_medical_vw AS
SELECT
    m.medicine_id,
    m.med_name,
    m.med_type,
    m.company,
    m.med_lno,
    m.details,
    m.unit_price,
    m.email_of_medical,
    s.store_name,
    s.owner_name,
    s.license_no,
    s.address,
    s.contact,
    s.email
FROM medicine_data m
JOIN medicaldata s
    ON m.email_of_medical = s.email;
