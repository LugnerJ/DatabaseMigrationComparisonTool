DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS security_logs;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP
);
CREATE TABLE work_logs (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    hours_worked DECIMAL(5, 2),
    description TEXT,
    log_date DATE
);
CREATE TABLE security_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_details TEXT,
    recorded_at TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON work_logs TO dev_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON work_logs TO analyst_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO projects (title, start_date, priority, department_id) VALUES ('Core Migration', '2023-01-01', 1, 1);
INSERT INTO projects (title, start_date, priority, department_id) VALUES ('Brand Refresh', '2023-02-01', 2, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 75000, 2);
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (1, 1, 8.0, 'Database Schema Design', '2023-05-10');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (2, 2, 4.5, 'Creative brainstorming', '2023-05-10');
INSERT INTO security_logs (event_type, event_details, recorded_at) VALUES ('INIT', 'Initial schema creation completed.', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
INSERT INTO security_logs (event_type, event_details, recorded_at) VALUES ('ALTER', 'Table structures updated.', CURRENT_TIMESTAMP);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 60000, 3);
INSERT INTO projects (title, start_date, priority, department_id) VALUES ('Internal Training', '2023-06-01', 3, 3);
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (3, 3, 2.0, 'Orientation', '2023-06-05');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (1, 1, 7.5, 'Query optimization', '2023-06-06');
INSERT INTO work_logs (employee_id, project_id, hours_worked, description, log_date) VALUES (2, 2, 5.0, 'Ad Campaign', '2023-06-06');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (3, 3, 'Trainee', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (2, 2, 'Contributor', CURRENT_TIMESTAMP);
INSERT INTO security_logs (event_type, event_details, recorded_at) VALUES ('SEED', 'Additional data seeded.', CURRENT_TIMESTAMP);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE work_logs ALTER COLUMN approved SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
INSERT INTO security_logs (event_type, event_details, recorded_at) VALUES ('CONFIG', 'Column defaults set.', CURRENT_TIMESTAMP)