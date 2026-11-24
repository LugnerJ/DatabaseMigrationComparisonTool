DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS reporting_user;

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    email VARCHAR(255),
    active BOOLEAN DEFAULT TRUE,
    joined_date DATE
);

CREATE TABLE employee_records (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    salary_grade INTEGER
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    update_note TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    allocation_percentage FLOAT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'San Francisco');
INSERT INTO departments (dept_name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 400000.00, 'Seattle');

INSERT INTO projects (project_name, start_date, status, budget_limit) VALUES ('Cloud Migration', '2023-01-01', 'Active', 100000.00);
INSERT INTO projects (project_name, start_date, status, budget_limit) VALUES ('Data Warehouse', '2023-02-15', 'Planning', 250000.00);
INSERT INTO projects (project_name, start_date, status, budget_limit) VALUES ('Security Audit', '2023-03-10', 'In Progress', 50000.00);

INSERT INTO users (username, email, joined_date) VALUES ('jdoe', 'john@example.com', '2023-01-01');
INSERT INTO users (username, email, joined_date) VALUES ('asmith', 'alice@example.com', '2023-01-05');
INSERT INTO users (username, email, joined_date) VALUES ('bwayne', 'bruce@example.com', '2023-02-01');

INSERT INTO tasks (project_id, task_title, description, deadline) VALUES (1, 'Initial Setup', 'Prepare cloud environment', '2023-02-01 12:00:00');
INSERT INTO tasks (project_id, task_title, description, deadline) VALUES (1, 'Data Export', 'Move data to cloud', '2023-03-01 12:00:00');
INSERT INTO tasks (project_id, task_title, description, deadline) VALUES (2, 'Requirement Gathering', 'Interview stakeholders', '2023-04-01 09:00:00');

INSERT INTO employee_records (user_id, dept_id, role_title, salary_grade) VALUES (1, 1, 'Software Engineer', 5);
INSERT INTO employee_records (user_id, dept_id, role_title, salary_grade) VALUES (2, 2, 'HR Manager', 6);
INSERT INTO employee_records (user_id, dept_id, role_title, salary_grade) VALUES (3, 1, 'Lead Architect', 8);

INSERT INTO project_assignments (project_id, user_id, assigned_role, allocation_percentage) VALUES (1, 1, 'Lead Dev', 100.0);
INSERT INTO project_assignments (project_id, user_id, assigned_role, allocation_percentage) VALUES (2, 3, 'Project Lead', 50.0);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours FLOAT;

INSERT INTO task_logs (task_id, update_note, severity_level) VALUES (1, 'Migration started', 'INFO');
INSERT INTO task_logs (task_id, update_note, severity_level) VALUES (1, 'Data transfer slow', 'WARNING');
INSERT INTO task_logs (task_id, update_note, severity_level) VALUES (2, 'Completed initial migration', 'INFO');

UPDATE departments SET contact_email = 'eng@corp.com' WHERE dept_name = 'Engineering';
UPDATE departments SET contact_email = 'hr@corp.com' WHERE dept_name = 'Human Resources';
UPDATE departments SET contact_email = 'sales@corp.com' WHERE dept_name = 'Sales';
UPDATE projects SET internal_code = 'CLD-001' WHERE project_name = 'Cloud Migration';
UPDATE projects SET internal_code = 'DWH-001' WHERE project_name = 'Data Warehouse';
UPDATE tasks SET priority_label = 'HIGH' WHERE task_title = 'Initial Setup';
UPDATE tasks SET priority_label = 'MEDIUM' WHERE task_title = 'Data Export';
UPDATE users SET phone_number = '555-0101' WHERE username = 'jdoe';
UPDATE users SET phone_number = '555-0102' WHERE username = 'asmith';
UPDATE employee_records SET employment_type = 'Full-time' WHERE role_title = 'Software Engineer';
UPDATE employee_records SET employment_type = 'Full-time' WHERE role_title = 'HR Manager';
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assigned_role = 'Lead Dev';
UPDATE project_assignments SET start_date = '2023-02-15' WHERE assigned_role = 'Project Lead';

ALTER TABLE users ADD COLUMN address_street VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(100)[];
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_records ADD COLUMN contract_expiry DATE;
ALTER TABLE task_logs ADD COLUMN author_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET owner_id = 3 WHERE project_name = 'Cloud Migration';
UPDATE tasks SET labels = ARRAY['urgent', 'core'] WHERE task_title = 'Initial Setup';
UPDATE employee_records SET contract_expiry = '2025-12-31' WHERE role_title = 'Software Engineer';
UPDATE task_logs SET author_id = 1 WHERE severity_level = 'INFO';
UPDATE project_assignments SET end_date = '2023-12-31' WHERE assigned_role = 'Lead Dev';
UPDATE users SET birth_date = '1990-05-15' WHERE username = 'jdoe';
UPDATE projects SET category = 'IT' WHERE project_name = 'Cloud Migration';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE employee_records ALTER COLUMN salary_grade SET DEFAULT 1;
ALTER TABLE task_logs ALTER COLUMN update_note SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0.0;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(10),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (table_name, operation_type) VALUES ('users', 'INSERT');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('projects', 'INSERT');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('tasks', 'UPDATE');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('departments', 'INSERT');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('employee_records', 'INSERT');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('project_assignments', 'INSERT');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('task_logs', 'INSERT');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('users', 'UPDATE');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('projects', 'UPDATE');
INSERT INTO audit_trail (table_name, operation_type) VALUES ('tasks', 'INSERT')