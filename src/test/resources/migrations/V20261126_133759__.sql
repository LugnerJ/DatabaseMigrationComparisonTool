DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(50),
    department_code VARCHAR(10),
    is_manager BOOLEAN DEFAULT FALSE,
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    description TEXT,
    budget_allocated INTEGER,
    total_hours_estimated INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assignee_id INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(20),
    priority VARCHAR(10),
    complexity_level INTEGER,
    description_notes TEXT,
    created_by VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100),
    hours_per_week INTEGER,
    is_primary BOOLEAN DEFAULT TRUE,
    access_level VARCHAR(20),
    supervisor_id INTEGER REFERENCES employees(emp_id),
    remarks TEXT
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

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS mobile_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_rate INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'Alice');
INSERT INTO employees VALUES (1, 1, 'John', 'Doe', 'john.doe@example.com', '2023-01-01', 80000, 'Developer', 'ENG01', FALSE, 'A101');
INSERT INTO projects VALUES (1, 'Cloud Migration', 1, '2023-02-01', '2023-12-31', 'Active', 1, 'Migration to AWS', 100000, 500, 1);
INSERT INTO tasks VALUES (1, 1, 'Setup VPC', 1, '2023-03-01 09:00:00', 'Pending', 'High', 5, 'Network config', 'Manager', FALSE);
INSERT INTO project_assignments VALUES (1, 1, 1, CURRENT_TIMESTAMP, 'Lead', 40, TRUE, 'Full', 1, 'Primary Lead');