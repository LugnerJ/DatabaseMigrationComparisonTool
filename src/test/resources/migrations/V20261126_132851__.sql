DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employee_details(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(50),
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employee_details TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
GRANT SELECT ON audit_logs TO auditor_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN office_building VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;

ALTER TABLE audit_logs ADD COLUMN user_performed VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN previous_value TEXT;
ALTER TABLE audit_logs ADD COLUMN new_value TEXT;

INSERT INTO departments VALUES (1, 'Engineering', 5000000, 'US-NY-01', 'ENG-001', 101, 2010, TRUE, 501);
INSERT INTO departments VALUES (2, 'Marketing', 2000000, 'UK-LDN-05', 'MKT-001', 102, 2012, TRUE, 502);
INSERT INTO employee_details VALUES (1001, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 85000, 1, 'M', '555-0101', '1990-05-15', 'Lead Eng', 'Bldg A');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-12-31', 1, 'Active', 'Global Solutions', 'Budgetary', FALSE, 150000);
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup Database', 1, 1001, '2023-02-01', FALSE, 5, 'Infrastructure', 'None');
INSERT INTO project_assignments VALUES (8001, 5001, 1001, 'Tech Lead', 40, '2023-01-01', '2024-12-31', 100, TRUE, 102);
INSERT INTO audit_logs VALUES (1, 'CREATE', '2023-01-01 10:00:00', 'projects', 'Initial setup', 'admin', '127.0.0.1', 'SESS001', NULL, 'New Project');