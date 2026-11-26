DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    dept_id INTEGER REFERENCES company_departments(dept_id)
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    completion_percentage INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT ON project_tasks TO junior_developer;
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-01', 80000, 'Active');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-02-01', 60000, 'Active');
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-03-01', 50000, 'Active');
INSERT INTO company_departments VALUES (10, 'Engineering', 'New York', 1);
INSERT INTO projects VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 500000, 10);
INSERT INTO project_members VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members VALUES (2, 101, 2, 'Developer');
INSERT INTO project_tasks VALUES (1, 101, 'Infrastructure setup', 1, 1, 100);
INSERT INTO project_tasks VALUES (2, 101, 'Database configuration', 2, 2, 50);
INSERT INTO project_tasks VALUES (3, 101, 'Load testing', 2, 3, 10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_flag VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN budget_allocation INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN working_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN working_hours_end TIME;
ALTER TABLE company_departments ADD COLUMN facility_manager VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE projects SET risk_level = 2 WHERE project_id = 101;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 1;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 2;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 3;
UPDATE company_departments SET floor_number = 5 WHERE dept_id = 10;
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP,
    user_involved VARCHAR(100),
    description TEXT
);
CREATE TABLE system_parameters (
    param_key VARCHAR(100) PRIMARY KEY,
    param_value TEXT,
    last_updated TIMESTAMP
);
INSERT INTO system_parameters VALUES ('timeout_seconds', '30', '2024-01-01 00:00:00');
INSERT INTO system_parameters VALUES ('max_connections', '100', '2024-01-01 00:00:00');
INSERT INTO system_parameters VALUES ('maintenance_mode', 'false', '2024-01-01 00:00:00');
COMMIT;