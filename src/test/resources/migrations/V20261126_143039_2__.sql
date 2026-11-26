DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location_city VARCHAR(50),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    manager_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER,
    project_status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE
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

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_square_footage INTEGER;
ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(30);

INSERT INTO departments VALUES (1, 'Engineering', 'ENG', 'New York', 500000, CURRENT_TIMESTAMP, TRUE, 'Critical infrastructure team', 'Alice Smith', 1200);
INSERT INTO departments VALUES (2, 'Marketing', 'MKT', 'San Francisco', 250000, CURRENT_TIMESTAMP, TRUE, 'Brand and outreach team', 'Bob Jones', 800);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 1, 95000, 'Senior Engineer', '555-0101', 'A', '1985-05-12', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Sarah', 'Smith', 'ssmith@corp.com', '2021-03-22', 1, 88000, 'Developer', '555-0102', 'B', '1990-11-23', 'Tom Smith');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 2000, 'In Progress', 'Client X', 150000, 'IT Infra');
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2024-06-01', 2, 102, 1500, 'Planned', 'Client Y', 75000, 'Creative');

INSERT INTO tasks VALUES (1001, 501, 'Setup environment', 101, '2023-02-01', FALSE, 5, 8, 'Basic server specs', TRUE);
INSERT INTO tasks VALUES (1002, 501, 'Data migration', 102, '2023-03-01', FALSE, 9, 7, 'Database dumps', TRUE);

INSERT INTO project_assignments VALUES (1, 101, 501, 'Lead', 500, '2023-01-01', 9, TRUE, 'Certified');
INSERT INTO project_assignments VALUES (2, 102, 501, 'Dev', 800, '2023-01-01', 8, FALSE, 'Ongoing');

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_task_assignee ON tasks(assigned_to);
CREATE INDEX idx_proj_assign_emp ON project_assignments(emp_id);
CREATE INDEX idx_proj_assign_proj ON project_assignments(project_id);

ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE projects RENAME COLUMN project_status TO status;
ALTER TABLE tasks RENAME COLUMN task_description TO summary;
ALTER TABLE project_assignments RENAME COLUMN role_description TO role_title;