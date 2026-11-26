DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_manager BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT ON audit_logs TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Chicago', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, is_manager) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, 75000);
INSERT INTO projects (title, description, start_date, status, manager_id) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 'in-progress', 1);
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Setup VPC', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Data Backup', 2, '2023-02-15');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 1, 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Marketing Lead');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'projects', 1, 'system');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'project_tasks', 1, 'manager');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'project_tasks', 2, 'manager');
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE is_manager = FALSE;
UPDATE projects SET status = 'completed' WHERE id = 1 AND status = 'in-progress';
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('UPDATE', 'projects', 1, 'automated_job');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('UPDATE', 'employees', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('UPDATE', 'departments', 1, 'finance');
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', 3, 60000);
INSERT INTO audit_logs (event_type, table_name, record_id, changed_by) VALUES ('INSERT', 'employees', 4, 'hr_user');