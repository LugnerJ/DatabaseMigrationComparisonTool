DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    depends_on_task_id INTEGER REFERENCES tasks(task_id)
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    work_date DATE NOT NULL,
    hours_spent INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN deadline DATE;

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON work_logs TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, role) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 'Developer');
INSERT INTO projects (title, description, manager_id) VALUES ('Alpha', 'Core infrastructure', 1);
INSERT INTO tasks (project_id, title, status, assigned_to) VALUES (1, 'Design DB', 'In Progress', 2);
INSERT INTO work_logs (task_id, employee_id, work_date, hours_spent) VALUES (1, 2, '2023-10-01', 8);

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN log_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN flags TEXT;
ALTER TABLE work_logs ADD COLUMN billing_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);