DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS reporting_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (project_id) REFERENCES projects(id)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    assignment_date DATE,
    role_title VARCHAR(255),
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (employee_id) REFERENCES employee_profiles(id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON employee_profiles TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON project_milestones TO migration_admin;
GRANT INSERT, UPDATE, DELETE ON project_assignments TO migration_admin;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 5000000.00, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Human Resources', 1000000.00, 'Building B', 'HR-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 2500000.00, 'Building C', 'SLS-001');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 88000, '2021-03-22');
INSERT INTO projects (title, description, start_date, status, client_name) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 'In Progress', 'BigCorp');
INSERT INTO project_milestones (project_id, milestone_name, deadline, progress_percentage) VALUES (1, 'Initial Audit', '2023-02-01', 100);
INSERT INTO project_milestones (project_id, milestone_name, deadline, progress_percentage) VALUES (1, 'Data Transfer', '2023-05-01', 50);
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_title) VALUES (1, 1, '2023-01-02', 'Lead Architect');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employee_profiles', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'project_milestones', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('INSERT', 'project_assignments', 1, 'admin');
UPDATE departments SET budget = 5500000.00 WHERE name = 'Engineering';
UPDATE employee_profiles SET salary = 100000 WHERE email = 'alice@company.com';
UPDATE projects SET status = 'Completed' WHERE title = 'Cloud Migration';
UPDATE project_milestones SET is_completed = TRUE WHERE milestone_name = 'Initial Audit';
UPDATE project_assignments SET hourly_rate = 150.00 WHERE role_title = 'Lead Architect';
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'employee_profiles', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'project_milestones', 1, 'admin');
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('UPDATE', 'project_assignments', 1, 'admin');