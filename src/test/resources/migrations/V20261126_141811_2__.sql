DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS logs;
DROP USER IF EXISTS app_user_1;
DROP USER IF EXISTS app_user_2;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE logs (
    id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user_1;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user_1;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_1;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_1;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_1;
GRANT SELECT ON logs TO app_user_1;

GRANT SELECT ON departments TO app_user_2;
GRANT SELECT ON employees TO app_user_2;
GRANT SELECT ON projects TO app_user_2;
GRANT SELECT ON tasks TO app_user_2;
GRANT SELECT ON project_assignments TO app_user_2;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'Wilson', 'bob.wilson@corp.com', 68000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (4, 'Charlie', 'Davis', 'charlie.davis@corp.com', 95000);

INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 500000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Data Warehouse', 250000.00, 'planning');
INSERT INTO projects (name, budget, status) VALUES ('Legacy Upgrade', 100000.00, 'completed');
INSERT INTO projects (name, budget, status) VALUES ('Mobile App', 300000.00, 'active');
INSERT INTO projects (name, budget, status) VALUES ('Security Audit', 50000.00, 'active');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Infrastructure Provisioning', 1, 80);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'ETL Pipeline', 2, 120);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (4, 'UI/UX Design', 3, 60);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (5, 'Threat Assessment', 1, 20);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 5, 'Data Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 4, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 1, 'Security Specialist');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);

INSERT INTO logs (log_level, message) VALUES ('INFO', 'System migration complete');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'User permissions configured');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Data successfully seeded');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Table columns updated');
INSERT INTO logs (log_level, message) VALUES ('INFO', 'Final verification passed');