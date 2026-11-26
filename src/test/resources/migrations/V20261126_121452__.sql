DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    additional_info TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000);

INSERT INTO projects (title, description, status, manager_id) VALUES ('Cloud Migration', 'Move servers to AWS', 'In Progress', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('New Website', 'Redesign portal', 'Planned', 2);

INSERT INTO tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 1, 1, 20);
INSERT INTO tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Database Export', 2, 2, 10);
INSERT INTO tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (2, 'Draft Wireframes', 3, 3, 15);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Database Admin');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 2, 'UI Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);

INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, additional_info) VALUES ('CREATE', 'departments', 1, 'admin', 'Initial setup');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, additional_info) VALUES ('CREATE', 'employees', 1, 'admin', 'Added new employee');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by, additional_info) VALUES ('CREATE', 'projects', 1, 'admin', 'Created project');

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;