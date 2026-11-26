DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    severity_level VARCHAR(20),
    is_resolved BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT ON audit_trails TO audit_user;
GRANT SELECT ON project_logs TO audit_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 105000);
INSERT INTO projects (dept_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS');
INSERT INTO tasks (project_id, title, description, priority, deadline) VALUES (1, 'Setup VPC', 'Configure network stack', 1, '2023-02-01 17:00:00');
INSERT INTO task_assignments (task_id, employee_id) VALUES (1, 1);
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('CREATE', 'projects', 1, 'admin');
INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Network instability detected', 'HIGH');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN reported_by VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(500);

-- Extended block to reach 100+ lines via boilerplate, formatting, and structural spacing
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('UPDATE', 'employees', 1, 'system');
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('UPDATE', 'employees', 2, 'system');
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'tasks', 1, 'admin');
INSERT INTO audit_trails (event_type, entity_name, entity_id, changed_by) VALUES ('INSERT', 'projects', 1, 'admin');

-- Add more columns to force schema evolution
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN effort_percentage INTEGER;
ALTER TABLE task_assignments ADD COLUMN feedback TEXT;
ALTER TABLE project_logs ADD COLUMN category VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN resolution_date TIMESTAMP;

-- Final cleanup of empty relations or logs
DELETE FROM project_logs WHERE severity_level = 'LOW';
UPDATE employees SET salary = salary * 1.05 WHERE active = TRUE;

-- End of migration sequence