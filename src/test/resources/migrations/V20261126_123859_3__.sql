DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employee_profiles(employee_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    record_id INTEGER
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employee_profiles(employee_id);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation, internal_code, office_floor) VALUES (1, 'Engineering', 'LOC-001', 500000.00, 'ENG', 2);
INSERT INTO departments (dept_id, dept_name, location_code, budget_allocation, internal_code, office_floor) VALUES (2, 'Marketing', 'LOC-002', 250000.00, 'MKT', 1);
INSERT INTO employee_profiles (employee_id, first_name, last_name, email, dept_id, hire_date, is_active, contract_type, secondary_email, emergency_contact) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', TRUE, 'Full-Time', 'john.d@provider.com', 'Jane Doe');
INSERT INTO employee_profiles (employee_id, first_name, last_name, email, dept_id, hire_date, is_active, contract_type, secondary_email, emergency_contact) VALUES (102, 'Alice', 'Smith', 'asmith@corp.com', 2, '2021-03-22', TRUE, 'Full-Time', 'alice.s@provider.com', 'Bob Smith');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_estimate, compliance_flag) VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 101, 150000.00, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id, budget_estimate, compliance_flag) VALUES (2, 'Website Redesign', '2024-06-01', '2024-09-30', 2, 102, 75000.00, FALSE);
INSERT INTO project_tasks (project_id, task_title, task_description, due_date, completion_percentage, priority_weight, reviewer_id) VALUES (1, 'Infrastructure Setup', 'Set up VPC and subnets', '2024-02-01', 100, 10, 101);
INSERT INTO project_tasks (project_id, task_title, task_description, due_date, completion_percentage, priority_weight, reviewer_id) VALUES (1, 'Data Migration', 'Migrate production databases', '2024-05-01', 50, 5, 101);
INSERT INTO project_tasks (project_id, task_title, task_description, due_date, completion_percentage, priority_weight, reviewer_id) VALUES (2, 'Wireframes', 'Create UI/UX designs', '2024-07-01', 80, 8, 102);
INSERT INTO audit_logs (event_type, executed_by, table_name, record_id) VALUES ('CREATE_TABLE', 'admin', 'departments', 1);
INSERT INTO audit_logs (event_type, executed_by, table_name, record_id) VALUES ('CREATE_TABLE', 'admin', 'employee_profiles', 1);
INSERT INTO audit_logs (event_type, executed_by, table_name, record_id) VALUES ('CREATE_TABLE', 'admin', 'projects', 1);
INSERT INTO audit_logs (event_type, executed_by, table_name, record_id) VALUES ('CREATE_USER', 'admin', 'migration_admin', 0);
INSERT INTO audit_logs (event_type, executed_by, table_name, record_id) VALUES ('GRANT_PERMISSIONS', 'admin', 'all_tables', 0);
UPDATE departments SET budget_allocation = 550000.00 WHERE dept_id = 1;
UPDATE projects SET compliance_flag = TRUE WHERE project_id = 2;
UPDATE project_tasks SET completion_percentage = 60 WHERE task_id = 2;
UPDATE employee_profiles SET is_active = FALSE WHERE employee_id = 102 AND hire_date < '2021-01-01';
UPDATE project_members SET role_description = 'Lead Developer' WHERE project_id = 1;
UPDATE audit_logs SET event_type = 'UPDATE_DATA' WHERE log_id = 1;
UPDATE projects SET priority_level = 1 WHERE project_name = 'Website Redesign';
UPDATE departments SET office_floor = 3 WHERE dept_name = 'Engineering';
UPDATE project_tasks SET task_title = 'Final Review' WHERE task_id = 3;
UPDATE employee_profiles SET secondary_email = 'new.email@corp.com' WHERE employee_id = 101;