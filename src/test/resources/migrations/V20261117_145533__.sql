DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-10', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-15', 92000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 102);
INSERT INTO tasks (task_id, project_id, title, description, status, estimated_hours) VALUES (1001, 501, 'Setup VPC', 'Configure network rules', 'In Progress', 20);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (1, 1001, 'Starting setup tomorrow', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 501, 101, 'Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN arch_review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_approved_by INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(100);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_step_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN automated_test_case_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_tag VARCHAR(100);