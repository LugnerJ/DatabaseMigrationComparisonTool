DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Johnson', 'alice.johnson@company.com', 2, 'HR Specialist');

INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Cloud Migration', 2, '2023-01-01', 'active');
INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('HR Portal Upgrade', 2, '2023-03-15', 'planned');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Setup VPC', 'Configure network settings', 1, '2023-02-01 10:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Migrate DB', 'Move production data', 2, '2023-02-15 12:00:00');

INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial setup started.');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'VPC configuration completed.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Lead Developer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (2, 3, 'HR Consultant', '2023-03-20');

INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'tasks', 1, 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN comment_details VARCHAR(255);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);