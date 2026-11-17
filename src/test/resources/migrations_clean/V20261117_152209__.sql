DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    office_code VARCHAR(20) UNIQUE NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget_code TEXT,
    headcount_limit INTEGER DEFAULT 50,
    cost_center_id INTEGER UNIQUE,
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    status VARCHAR(50) DEFAULT 'ACTIVE'
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating_score NUMERIC(5, 2),
    comments TEXT,
    reviewer_name VARCHAR(200),
    is_finalized BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_code VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    role_description TEXT,
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO manager_user;
GRANT SELECT ON office_locations TO manager_user;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN office_key_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_count INTEGER;

ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_manager VARCHAR(200);
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE departments ADD COLUMN printer_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;

ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN wifi_password VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN emergency_exit_plan_url TEXT;
ALTER TABLE office_locations ADD COLUMN reception_phone_number VARCHAR(20);

ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN bonus_eligibility_flag BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN manager_feedback_summary TEXT;

ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN kpi_target_value NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN phase_id VARCHAR(50);

INSERT INTO office_locations (office_code, city, country) VALUES ('HQ-01', 'Berlin', 'Germany');
INSERT INTO departments (department_name, location_id) VALUES ('Engineering', 1);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Admin', 'System', 'admin@corp.internal', '2023-01-01');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO manager_user;
GRANT USAGE ON SCHEMA public TO analyst_user;