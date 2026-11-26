DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    description TEXT,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE company_metadata (
    key VARCHAR(50) PRIMARY KEY,
    value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 88000, 'Software Engineer');
INSERT INTO projects (department_id, title, start_date, end_date, priority, status) VALUES (1, 'Migration Project', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (project_id, employee_id, description, deadline, completed, estimated_hours) VALUES (1, 1, 'Setup Database', '2023-02-01 12:00:00', TRUE, 40);
INSERT INTO tasks (project_id, employee_id, description, deadline, completed, estimated_hours) VALUES (1, 2, 'Write Migration Scripts', '2023-03-01 12:00:00', FALSE, 120);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, UPDATE ON tasks TO junior_developer;
GRANT SELECT ON project_assignments TO junior_developer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN efficiency_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE company_metadata ADD COLUMN category VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN version_major INTEGER;
ALTER TABLE company_metadata ADD COLUMN version_minor INTEGER;
INSERT INTO company_metadata (key, value, category, version_major, version_minor) VALUES ('APP_NAME', 'DB_MANAGER', 'SYSTEM', 1, 0);
INSERT INTO company_metadata (key, value, category, version_major, version_minor) VALUES ('ENV', 'PROD', 'SYSTEM', 1, 0);
UPDATE employees SET salary = salary * 1.05 WHERE job_title = 'Senior Developer';
UPDATE tasks SET completed = TRUE WHERE deadline < '2023-01-01';
DELETE FROM company_metadata WHERE key = 'DEBUG_MODE';
CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_context VARCHAR(100)
);
ALTER TABLE audit_log ADD COLUMN table_affected VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN row_id INTEGER;
INSERT INTO audit_log (event_type, user_context, table_affected, row_id) VALUES ('CREATE', 'system_admin', 'departments', 1);
INSERT INTO audit_log (event_type, user_context, table_affected, row_id) VALUES ('CREATE', 'system_admin', 'employees', 1);