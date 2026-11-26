DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS auditor_role;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_skills (
    skill_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_name VARCHAR(100),
    proficiency_level INTEGER,
    certification_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage NUMERIC(5, 2)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE ROLE analyst_role;
CREATE ROLE auditor_role;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO analyst_user;
GRANT auditor_role TO auditor_user;

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON employees TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON employee_skills TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO analyst_role;

GRANT SELECT ON departments TO auditor_role;
GRANT SELECT ON employees TO auditor_role;
GRANT SELECT ON employee_skills TO auditor_role;
GRANT SELECT ON project_assignments TO auditor_role;
GRANT SELECT ON audit_logs TO auditor_role;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'London', 1000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Marketing', 'Tokyo', 2000000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 90000, 'Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 95000, 'Lead Developer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-05', 75000, 'HR Manager');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (104, 3, 'Bob', 'Wilson', 'bob.wilson@company.com', '2022-07-19', 82000, 'Marketing Specialist');

INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, certification_date) VALUES (1, 101, 'Python', 5, '2020-06-01');
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, certification_date) VALUES (2, 101, 'SQL', 4, '2020-08-15');
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, certification_date) VALUES (3, 102, 'Java', 5, '2021-09-10');
INSERT INTO employee_skills (skill_id, emp_id, skill_name, proficiency_level, certification_date) VALUES (4, 103, 'Communication', 4, '2019-12-20');

INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (1, 101, 'Project Alpha', '2023-01-01', '2023-12-31', 50.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (2, 102, 'Project Alpha', '2023-01-01', '2023-12-31', 100.00);
INSERT INTO project_assignments (assignment_id, emp_id, project_name, start_date, end_date, allocation_percentage) VALUES (3, 104, 'Project Beta', '2023-02-01', '2023-08-01', 75.00);

INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Added new department');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee 101');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee 102');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee 103');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee 104');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employee_skills', 'INSERT', 'admin', 'Added skill 1');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employee_skills', 'INSERT', 'admin', 'Added skill 2');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employee_skills', 'INSERT', 'admin', 'Added skill 3');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('employee_skills', 'INSERT', 'admin', 'Added skill 4');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('project_assignments', 'INSERT', 'admin', 'Added assignment 1');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('project_assignments', 'INSERT', 'admin', 'Added assignment 2');
INSERT INTO audit_logs (table_name, action_type, executed_by, details) VALUES ('project_assignments', 'INSERT', 'admin', 'Added assignment 3');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN full_time_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_notes_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_window_start TIME;
ALTER TABLE departments ADD COLUMN maintenance_window_end TIME;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;

ALTER TABLE employee_skills ADD COLUMN validated_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_skills ADD COLUMN training_hours_required INTEGER;
ALTER TABLE employee_skills ADD COLUMN mentor_id INTEGER;
ALTER TABLE employee_skills ADD COLUMN skill_category VARCHAR(100);
ALTER TABLE employee_skills ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employee_skills ADD COLUMN expiration_date DATE;
ALTER TABLE employee_skills ADD COLUMN renewal_count INTEGER DEFAULT 0;
ALTER TABLE employee_skills ADD COLUMN assessment_score INTEGER;
ALTER TABLE employee_skills ADD COLUMN external_provider_name VARCHAR(255);
ALTER TABLE employee_skills ADD COLUMN internal_approval_date DATE;

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN completion_status_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_facing_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN travel_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN archived_status BOOLEAN DEFAULT FALSE