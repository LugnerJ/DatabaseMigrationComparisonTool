DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_code CHAR(10) UNIQUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated INTEGER,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    status VARCHAR(20),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    hours_logged INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(30);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE tasks ADD COLUMN blockers_identified TEXT;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(15);

ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_overtime BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN remote_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN onsite_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_applied BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN unit_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN target_growth_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;

INSERT INTO departments (department_id, name, budget, location, established_date, department_code) VALUES (1, 'Engineering', 500000, 'Building A', '2020-01-01', 'ENG01');
INSERT INTO departments (department_id, name, budget, location, established_date, department_code) VALUES (2, 'Marketing', 200000, 'Building B', '2020-02-01', 'MKT01');
INSERT INTO departments (department_id, name, budget, location, established_date, department_code) VALUES (3, 'Human Resources', 100000, 'Building C', '2020-03-01', 'HR01');
INSERT INTO departments (department_id, name, budget, location, established_date, department_code) VALUES (4, 'Sales', 300000, 'Building D', '2020-04-01', 'SLS01');
INSERT INTO departments (department_id, name, budget, location, established_date, department_code) VALUES (5, 'Support', 150000, 'Building E', '2020-05-01', 'SUP01');