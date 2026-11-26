DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours REAL
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;

INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Marketing', 'LAX-02', 250000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Human Resources', 'CHI-03', 100000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'ACTIVE');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000, 'ACTIVE');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000, 'ACTIVE');

INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Website Redesign', '2024-02-15', '2024-08-30', 2);

INSERT INTO tasks (proj_id, assigned_to, task_description, is_completed, estimated_hours) VALUES (1, 1, 'Database Schema Refactoring', FALSE, 40.5);
INSERT INTO tasks (proj_id, assigned_to, task_description, is_completed, estimated_hours) VALUES (1, 2, 'API Endpoint Updates', TRUE, 25.0);
INSERT INTO tasks (proj_id, assigned_to, task_description, is_completed, estimated_hours) VALUES (2, 3, 'Content Migration', FALSE, 60.0);

INSERT INTO task_comments (task_id, comment_body, author_id, created_at) VALUES (1, 'Starting refactoring now.', 1, CURRENT_TIMESTAMP);
INSERT INTO task_comments (task_id, comment_body, author_id, created_at) VALUES (2, 'Completed the API endpoints.', 2, CURRENT_TIMESTAMP);

INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (proj_id, emp_id, role_name) VALUES (2, 3, 'Content Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(15);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'PROBATION';
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status_tracking VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN resolution_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN operational_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocked_by_task INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_commitment_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN deadline_date DATE;
ALTER TABLE task_comments ADD COLUMN priority_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(30);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_access_level INTEGER;
ALTER TABLE departments ADD COLUMN address_line_one VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER;
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN city_location VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE employees ADD COLUMN primary_skillset VARCHAR(200);