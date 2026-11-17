DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(12, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(10, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO lead_developer;
GRANT SELECT ON employees TO lead_developer;
GRANT SELECT, UPDATE ON projects TO lead_developer;
GRANT SELECT ON project_members TO lead_developer;
GRANT SELECT, UPDATE ON project_tasks TO lead_developer;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 95000.00, 1);

INSERT INTO projects (project_name, start_date, end_date, lead_emp_id) VALUES ('Database Migration', '2023-01-01', '2024-01-01', 3);
INSERT INTO projects (project_name, start_date, end_date, lead_emp_id) VALUES ('Web Redesign', '2023-06-01', '2023-12-31', 1);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Tester');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 2, 'Designer');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) VALUES (1, 'Schema design', 1, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) VALUES (1, 'Migration script', 2, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, deadline) VALUES (2, 'CSS cleanup', 3, 2, '2023-07-01 17:00:00');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Planning';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);