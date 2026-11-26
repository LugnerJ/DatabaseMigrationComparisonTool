DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 3,
    deadline TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    log_message TEXT,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_code VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE ON roles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_logs TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;

GRANT SELECT ON departments TO app_analyst;
GRANT SELECT ON employees TO app_analyst;
GRANT SELECT ON roles TO app_analyst;
GRANT SELECT ON tasks TO app_analyst;
GRANT SELECT ON task_logs TO app_analyst;
GRANT SELECT ON project_assignments TO app_analyst;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'San Francisco', 200000.00);
INSERT INTO roles (role_name, description, access_level) VALUES ('Admin', 'Full access', 10);
INSERT INTO roles (role_name, description, access_level) VALUES ('Developer', 'Standard engineering access', 5);
INSERT INTO employees (first_name, last_name, email, dept_id, role_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 2, 85000);
INSERT INTO tasks (title, assigned_to, priority) VALUES ('Migration Script', 1, 1);
INSERT INTO task_logs (task_id, log_message) VALUES (1, 'Initial task creation');
INSERT INTO project_assignments (emp_id, project_code, hours_allocated) VALUES (1, 'PROJ-001', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN phone_line VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE roles ADD COLUMN permissions_json TEXT;
ALTER TABLE roles ADD COLUMN inherits_from INTEGER;
ALTER TABLE roles ADD COLUMN is_system_role BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN max_salary_cap INTEGER;
ALTER TABLE roles ADD COLUMN requires_mfa BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;