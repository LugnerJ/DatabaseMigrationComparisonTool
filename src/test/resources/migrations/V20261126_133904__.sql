DROP TABLE IF EXISTS effort_logs;
DROP TABLE IF EXISTS work_items;
DROP TABLE IF EXISTS staff_members;
DROP TABLE IF EXISTS company_units;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE staff_members (
    staff_id SERIAL PRIMARY KEY,
    given_name VARCHAR(100) NOT NULL,
    surname VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    unit_id INT REFERENCES company_units(unit_id),
    rank_level INT DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE work_items (
    item_id SERIAL PRIMARY KEY,
    item_label VARCHAR(500) NOT NULL,
    item_detail TEXT,
    priority INT,
    worker_id INT REFERENCES staff_members(staff_id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    progress_percentage INT DEFAULT 0,
    category VARCHAR(100)
);

CREATE TABLE effort_logs (
    log_id SERIAL PRIMARY KEY,
    staff_id INT REFERENCES staff_members(staff_id),
    item_id INT REFERENCES work_items(item_id),
    log_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    time_spent INT DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO company_units (unit_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO company_units (unit_name, office_location, budget_code) VALUES ('HR', 'Building B', 102);
INSERT INTO company_units (unit_name, office_location, budget_code) VALUES ('Sales', 'Building C', 103);
INSERT INTO company_units (unit_name, office_location, budget_code) VALUES ('Marketing', 'Building A', 104);
INSERT INTO company_units (unit_name, office_location, budget_code) VALUES ('Support', 'Building B', 105);

INSERT INTO staff_members (given_name, surname, email, hire_date, salary, unit_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-10', 85000.00, 1);
INSERT INTO staff_members (given_name, surname, email, hire_date, salary, unit_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-15', 92000.00, 1);
INSERT INTO staff_members (given_name, surname, email, hire_date, salary, unit_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2021-03-22', 75000.00, 2);
INSERT INTO staff_members (given_name, surname, email, hire_date, salary, unit_id) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-07-01', 68000.00, 3);
INSERT INTO staff_members (given_name, surname, email, hire_date, salary, unit_id) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', '2023-01-10', 71000.00, 4);

INSERT INTO work_items (item_label, item_detail, priority, worker_id, due_date, estimated_hours, category) VALUES ('Fix Login Bug', 'Resolve timeout during OAuth', 1, 1, '2023-12-01', 10, 'Bugfix');
INSERT INTO work_items (item_label, item_detail, priority, worker_id, due_date, estimated_hours, category) VALUES ('Update Documentation', 'Write API guides', 3, 2, '2023-12-15', 20, 'Docs');
INSERT INTO work_items (item_label, item_detail, priority, worker_id, due_date, estimated_hours, category) VALUES ('Q4 Performance Review', 'Analyze team output', 2, 3, '2023-12-20', 15, 'Admin');
INSERT INTO work_items (item_label, item_detail, priority, worker_id, due_date, estimated_hours, category) VALUES ('Client Outreach', 'Call major accounts', 1, 4, '2023-12-22', 40, 'Sales');
INSERT INTO work_items (item_label, item_detail, priority, worker_id, due_date, estimated_hours, category) VALUES ('Social Media Campaign', 'Prepare graphics', 2, 5, '2023-12-25', 25, 'Marketing');

INSERT INTO effort_logs (staff_id, item_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO effort_logs (staff_id, item_id, role_description) VALUES (2, 2, 'Technical Writer');
INSERT INTO effort_logs (staff_id, item_id, role_description) VALUES (3, 3, 'Reviewer');
INSERT INTO effort_logs (staff_id, item_id, role_description) VALUES (4, 4, 'Account Executive');
INSERT INTO effort_logs (staff_id, item_id, role_description) VALUES (5, 5, 'Creative Lead');

ALTER TABLE staff_members ADD COLUMN seniority_years INT DEFAULT 0;
ALTER TABLE staff_members ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE staff_members ADD COLUMN last_login TIMESTAMP;
ALTER TABLE work_items ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE work_items ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE work_items ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE company_units ADD COLUMN internal_code CHAR(5);
ALTER TABLE company_units ADD COLUMN manager_id INT;
ALTER TABLE effort_logs ADD COLUMN phase_name VARCHAR(50);

UPDATE staff_members SET seniority_years = EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date));
UPDATE work_items SET severity_level = 'Medium' WHERE priority = 2;
UPDATE work_items SET is_flagged = TRUE WHERE priority = 1;
UPDATE effort_logs SET phase_name = 'Initiation' WHERE log_date < '2024-01-01';
UPDATE company_units SET internal_code = 'D' || unit_id::text;
UPDATE staff_members SET preferred_name = given_name WHERE preferred_name IS NULL;
UPDATE effort_logs SET is_completed = TRUE WHERE time_spent >= 0;
UPDATE company_units SET manager_id = 1 WHERE unit_name = 'Engineering';

ALTER TABLE staff_members ADD COLUMN security_clearance INT DEFAULT 0;
ALTER TABLE staff_members ADD COLUMN clearance_date DATE;
ALTER TABLE work_items ADD COLUMN review_status VARCHAR(30);
ALTER TABLE work_items ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE company_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_units ADD COLUMN fiscal_year_start DATE;
ALTER TABLE effort_logs ADD COLUMN cost_allocation NUMERIC(12,2);
ALTER TABLE effort_logs ADD COLUMN vendor_id INT;

UPDATE staff_members SET security_clearance = 1 WHERE salary > 80000;
UPDATE work_items SET review_status = 'Pending' WHERE priority = 1;
UPDATE company_units SET region_code = 'NORTH';
UPDATE effort_logs SET cost_allocation = 150.00 WHERE time_spent >= 0;

ALTER TABLE staff_members ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN dental_insurance_id VARCHAR(50);
ALTER TABLE work_items ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE work_items ADD COLUMN dependency_id INT;
ALTER TABLE company_units ADD COLUMN mailing_address TEXT;
ALTER TABLE effort_logs ADD COLUMN approver_id INT;
ALTER TABLE effort_logs ADD COLUMN feedback_text TEXT;

UPDATE staff_members SET health_insurance_id = 'H-' || staff_id::text;
UPDATE company_units SET mailing_address = '123 Main St, ' || office_location;
UPDATE effort_logs SET feedback_text = 'Excellent' WHERE time_spent >= 0;

ALTER TABLE staff_members ADD COLUMN bio_summary TEXT;
ALTER TABLE staff_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE work_items ADD COLUMN platform VARCHAR(20);
ALTER TABLE work_items ADD COLUMN bug_severity INT;
ALTER TABLE company_units ADD COLUMN max_headcount INT;
ALTER TABLE company_units ADD COLUMN unit_type VARCHAR(20);
ALTER TABLE effort_logs ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE effort_logs ADD COLUMN vat_amount NUMERIC(10,2);

UPDATE staff_members SET bio_summary = 'Experienced employee';
UPDATE work_items SET platform = 'Web';
UPDATE company_units SET max_headcount = 50;
UPDATE effort_logs SET billing_rate = 100.00;

ALTER TABLE staff_members ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE staff_members ADD COLUMN timezone VARCHAR(50);
ALTER TABLE work_items ADD COLUMN version_number VARCHAR(10);
ALTER TABLE work_items ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE company_units ADD COLUMN building_number INT;
ALTER TABLE company_units ADD COLUMN parking_spot_count INT;
ALTER TABLE effort_logs ADD COLUMN currency_code CHAR(3);
ALTER TABLE effort_logs ADD COLUMN exchange_rate NUMERIC(8,4);

UPDATE staff_members SET language_preference = 'EN', timezone = 'UTC';
UPDATE effort_logs SET currency_code = 'USD', exchange_rate = 1.0000;