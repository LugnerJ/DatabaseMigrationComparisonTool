DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER,
    performance_score FLOAT8,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    status VARCHAR(20),
    deadline DATE,
    estimated_hours FLOAT8,
    actual_hours FLOAT8
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_code VARCHAR(20),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_start DATE,
    assignment_end DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'US-CA', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'UK-LON', 300000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 5, 4.8, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 3, 4.2, FALSE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 4, 4.5, TRUE);

INSERT INTO tasks VALUES (1001, 'Refactor Legacy Code', 102, 1, 'In Progress', '2024-12-31', 40.0, 15.5);
INSERT INTO tasks VALUES (1002, 'Database Migration', 101, 1, 'Pending', '2024-11-15', 80.0, 0.0);
INSERT INTO tasks VALUES (1003, 'Draft Quarterly Report', 103, 2, 'Completed', '2024-10-01', 20.0, 20.0);

INSERT INTO project_assignments VALUES (501, 'P-ALPHA', 101, 'Lead Architect', '2024-01-01', '2024-12-31');
INSERT INTO project_assignments VALUES (502, 'P-BETA', 102, 'Backend Developer', '2024-02-01', '2024-06-01');

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_weight FLOAT8 DEFAULT 1.0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN client_billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_zone INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contingency_fund NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN signage_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage FLOAT8;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN visitor_capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN training_certifications TEXT;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE departments ADD COLUMN ethernet_port_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_limit FLOAT8;
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;