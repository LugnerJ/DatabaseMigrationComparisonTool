DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS staff_members;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS entry_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10),
    latitude NUMERIC(10, 6),
    longitude NUMERIC(10, 6),
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE staff_members (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary_basis NUMERIC(15, 2),
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    contact_phone VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    dept_head_id INTEGER REFERENCES staff_members(employee_id),
    budget_limit NUMERIC(18, 2),
    established_date DATE,
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    assigned_dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    target_end_date DATE,
    priority_level INTEGER,
    completion_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    resource_type VARCHAR(100),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    acquisition_cost NUMERIC(12, 2),
    serial_number VARCHAR(100),
    warranty_expiry DATE
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES staff_members(employee_id),
    review_date DATE,
    rating_score INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    employee_id INTEGER REFERENCES staff_members(employee_id),
    role_description VARCHAR(200),
    hours_allocated NUMERIC(10, 2),
    assigned_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE entry_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO analyst_role;
GRANT SELECT ON staff_members TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON company_projects TO analyst_role;
GRANT SELECT ON department_resources TO analyst_role;
GRANT SELECT ON employee_performance TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT ALL PRIVILEGES ON office_locations TO manager_role;
GRANT ALL PRIVILEGES ON staff_members TO manager_role;
GRANT ALL PRIVILEGES ON company_departments TO manager_role;
GRANT ALL PRIVILEGES ON company_projects TO manager_role;
GRANT ALL PRIVILEGES ON department_resources TO manager_role;
GRANT ALL PRIVILEGES ON employee_performance TO manager_role;
GRANT ALL PRIVILEGES ON project_assignments TO manager_role;

GRANT analyst_role TO entry_user;

ALTER TABLE staff_members ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE staff_members ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE staff_members ADD COLUMN office_id INTEGER REFERENCES office_locations(location_id);
ALTER TABLE company_projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN managed_by_id INTEGER REFERENCES staff_members(employee_id);
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN assigned_to_employee INTEGER REFERENCES staff_members(employee_id);
ALTER TABLE department_resources ADD COLUMN storage_location VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_text TEXT;
ALTER TABLE employee_performance ADD COLUMN needs_follow_up BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(12, 2);

INSERT INTO office_locations VALUES (1, 'Headquarters', 'New York', 'NY', 40.7128, -74.0060, 10, TRUE, CURRENT_TIMESTAMP);
INSERT INTO staff_members (employee_id, first_name, last_name, email_address, hire_date) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2023-01-15');
INSERT INTO company_departments VALUES (1, 'Engineering', 101, 500000.00, '2020-05-20', 'ENG-001');
INSERT INTO company_projects VALUES (500, 'Migration Project', 1, '2024-01-01', '2024-12-31', 1, 0.00, 'REF-999', 101, FALSE);
INSERT INTO department_resources VALUES (9001, 'Workstation', 1, 2500.00, 'SN-12345', '2026-01-01', 'Operational', 101, 'Desk 4A');
INSERT INTO employee_performance VALUES (1001, 101, '2024-06-01', 5, 'Excellent performance', 'Management', 'I am happy', 'Great teammate', FALSE);
INSERT INTO project_assignments VALUES (9999, 500, 101, 'Lead Developer', 40.00, CURRENT_TIMESTAMP, TRUE, 1, 150.00);