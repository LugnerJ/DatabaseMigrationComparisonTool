DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_records;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employee_profiles(employee_id),
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employee_profiles(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_records (
    record_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_details TEXT,
    severity_level VARCHAR(20),
    is_resolved BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_assignments TO analyst_user;

GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON project_tasks TO manager_user;
GRANT ALL PRIVILEGES ON project_logs TO manager_user;
GRANT SELECT ON departments TO manager_user;

INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 300000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (4, 'Sales', 'Building D', 250000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (5, 'Legal', 'Building E', 100000.00);

INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'asmith@company.com', '2020-01-15', 95000);
INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bjones@company.com', '2021-03-22', 88000);
INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'cbrown@company.com', '2019-11-10', 75000);
INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (104, 3, 'Diana', 'Prince', 'dprince@company.com', '2022-06-01', 92000);
INSERT INTO employee_profiles (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (105, 4, 'Edward', 'Norton', 'enorton@company.com', '2023-01-10', 82000);

INSERT INTO projects (project_id, manager_id, title, start_date, status) VALUES (1001, 101, 'Cloud Migration', '2023-07-01', 'Active');
INSERT INTO projects (project_id, manager_id, title, start_date, status) VALUES (1002, 104, 'Brand Revamp', '2023-08-15', 'Planning');
INSERT INTO projects (project_id, manager_id, title, start_date, status) VALUES (1003, 101, 'Security Audit', '2023-09-01', 'Active');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (5001, 1001, 'Database Refactor', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (5002, 1001, 'API Documentation', 2, 20);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (5003, 1003, 'Network Scan', 1, 30);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours) VALUES (5004, 1002, 'Graphic Design', 3, 50);

ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE employee_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
ALTER TABLE employee_profiles ADD COLUMN personal_bio TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN project_alias VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE audit_records ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN author_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN estimated_budget NUMERIC(15, 2);
ALTER TABLE audit_records ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN timestamp_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE task_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE audit_records ADD COLUMN affected_rows INTEGER;
ALTER TABLE project_logs ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN skill_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE audit_records ADD COLUMN error_code VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE employee_profiles ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE audit_records ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE employee_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_division VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE audit_records ADD COLUMN client_app_version VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN log_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE task_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE audit_records ADD COLUMN user_agent TEXT;
ALTER TABLE project_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;