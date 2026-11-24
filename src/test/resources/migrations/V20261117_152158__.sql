DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INT REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    status VARCHAR(50),
    assigned_to INT REFERENCES employees(id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 750000.00, 'Tokyo');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-05-20', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-08-10', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-03-01', 3);

INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, start_date, end_date, manager_id) VALUES ('Web Redesign', '2023-06-01', '2024-06-01', 2);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Project Coordinator');

INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (1, 'Schema Design', 1, 'Completed', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (1, 'Data Migration', 2, 'In Progress', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (2, 'Wireframes', 1, 'Planned', 3);
INSERT INTO project_tasks (project_id, task_name, priority, status, assigned_to) VALUES (2, 'Asset Collection', 3, 'Planned', 3);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INT REFERENCES employees(id);
ALTER TABLE project_members ADD COLUMN assigned_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_dept_id INT REFERENCES departments(id);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT REFERENCES project_tasks(id);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE employees ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INT;
ALTER TABLE employees ADD COLUMN skill_set VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective VARCHAR(500);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_function VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN manager_id INT REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN manager_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INT REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20)