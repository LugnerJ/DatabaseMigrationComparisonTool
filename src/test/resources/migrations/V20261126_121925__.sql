DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_skill_map;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE analyst_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skills (
    skill_id INTEGER PRIMARY KEY,
    skill_name VARCHAR(50) UNIQUE NOT NULL,
    category VARCHAR(50),
    proficiency_level INTEGER
);

CREATE TABLE employee_skill_map (
    map_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    skill_id INTEGER REFERENCES skills(skill_id),
    acquired_date DATE,
    years_experience INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_score INTEGER,
    allocated_hours INTEGER,
    notes TEXT
);

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON skills TO analyst_role;
GRANT SELECT ON employee_skill_map TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT analyst_role TO intern_user;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (101, 'John', 'Doe', 'j.doe@example.com', '2020-01-01', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (102, 'Jane', 'Smith', 'j.smith@example.com', '2021-02-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (103, 'Alice', 'Brown', 'a.brown@example.com', '2019-05-20', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (104, 'Bob', 'Wilson', 'b.wilson@example.com', '2022-03-10', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id) VALUES (105, 'Charlie', 'Davis', 'c.davis@example.com', '2023-07-22', 4);

INSERT INTO skills (skill_id, skill_name, category) VALUES (1, 'SQL', 'Tech');
INSERT INTO skills (skill_id, skill_name, category) VALUES (2, 'Python', 'Tech');
INSERT INTO skills (skill_id, skill_name, category) VALUES (3, 'Leadership', 'Soft');
INSERT INTO skills (skill_id, skill_name, category) VALUES (4, 'Communication', 'Soft');
INSERT INTO skills (skill_id, skill_name, category) VALUES (5, 'Accounting', 'Finance');

INSERT INTO employee_skill_map (map_id, emp_id, skill_id) VALUES (1, 101, 1);
INSERT INTO employee_skill_map (map_id, emp_id, skill_id) VALUES (2, 101, 2);
INSERT INTO employee_skill_map (map_id, emp_id, skill_id) VALUES (3, 102, 1);
INSERT INTO employee_skill_map (map_id, emp_id, skill_id) VALUES (4, 103, 3);
INSERT INTO employee_skill_map (map_id, emp_id, skill_id) VALUES (5, 104, 5);

INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (1, 101, 'Database Migration', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (2, 101, 'API Development', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (3, 102, 'Database Migration', 'Active');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (4, 104, 'Audit 2024', 'Planned');
INSERT INTO project_assignments (assignment_id, emp_id, project_name, status) VALUES (5, 105, 'Social Campaign', 'Ongoing');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN status_code INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);

ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN;

ALTER TABLE skills ADD COLUMN description TEXT;
ALTER TABLE skills ADD COLUMN certification_required BOOLEAN;
ALTER TABLE skills ADD COLUMN last_updated_by INTEGER;
ALTER TABLE skills ADD COLUMN review_period_months INTEGER;
ALTER TABLE skills ADD COLUMN is_deprecated BOOLEAN;
ALTER TABLE skills ADD COLUMN min_score_to_pass INTEGER;
ALTER TABLE skills ADD COLUMN training_link TEXT;
ALTER TABLE skills ADD COLUMN resource_hours_est INTEGER;
ALTER TABLE skills ADD COLUMN internal_code VARCHAR(15);
ALTER TABLE skills ADD COLUMN manager_approval_needed BOOLEAN;

ALTER TABLE employee_skill_map ADD COLUMN certification_date DATE;
ALTER TABLE employee_skill_map ADD COLUMN expiry_date DATE;
ALTER TABLE employee_skill_map ADD COLUMN verified_by INTEGER;
ALTER TABLE employee_skill_map ADD COLUMN notes TEXT;
ALTER TABLE employee_skill_map ADD COLUMN source_of_proof VARCHAR(100);
ALTER TABLE employee_skill_map ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_skill_map ADD COLUMN mentor_id INTEGER;
ALTER TABLE employee_skill_map ADD COLUMN is_active_mapping BOOLEAN;
ALTER TABLE employee_skill_map ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employee_skill_map ADD COLUMN last_validated_at TIMESTAMP;

ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN total_budget_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN jira_ticket_url TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_tag VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN stakeholders TEXT;