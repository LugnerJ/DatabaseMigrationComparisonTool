DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 250000.00), ('Sales', 300000.00), ('HR', 150000.00), ('IT', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 95000), (1, 'Bob', 'Johnson', 'bob.johnson@company.com', '2021-03-22', 85000), (2, 'Charlie', 'Davis', 'charlie.davis@company.com', '2019-11-10', 75000), (3, 'Diana', 'Evans', 'diana.evans@company.com', '2022-05-05', 80000), (4, 'Eve', 'Foster', 'eve.foster@company.com', '2023-01-10', 70000);
INSERT INTO projects (department_id, project_name, start_date, end_date, status) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 'In Progress'), (1, 'Security Audit', '2023-09-01', '2023-12-31', 'Planned'), (2, 'Brand Relaunch', '2023-07-01', '2024-01-01', 'In Progress'), (3, 'Lead Gen Campaign', '2023-08-01', '2023-11-01', 'Completed'), (5, 'Network Upgrade', '2023-10-01', '2024-03-01', 'Planned');
INSERT INTO project_tasks (project_id, title, description, priority, due_date) VALUES (1, 'Initial Analysis', 'Analyze existing architecture', 1, '2023-07-01'), (1, 'Data Backup', 'Perform full database backup', 1, '2023-07-15'), (3, 'Logo Design', 'Create new company logo', 2, '2023-08-15'), (4, 'Email Blast', 'Send out newsletter', 3, '2023-09-01'), (2, 'Pentest', 'Conduct security penetration test', 1, '2023-11-15');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_01;
GRANT INSERT, UPDATE, DELETE ON employees TO application_user_01;
GRANT INSERT, UPDATE, DELETE ON project_tasks TO application_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_02;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
INSERT INTO audit_logs (action_type, table_name, record_id, performed_by) VALUES ('CREATE', 'departments', 1, 'admin'), ('CREATE', 'departments', 2, 'admin'), ('CREATE', 'employees', 1, 'admin'), ('CREATE', 'employees', 2, 'admin'), ('CREATE', 'projects', 1, 'admin');
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_audit_performed_at ON audit_logs(performed_at);
CREATE INDEX idx_project_members_employee ON project_members(employee_id);