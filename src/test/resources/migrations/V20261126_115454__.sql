DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS api_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    emergency_contact_name VARCHAR(200)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    affected_record_id INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER api_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT ON audit_logs TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON projects TO api_user;
GRANT SELECT ON project_tasks TO api_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 1, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-06-15', 2, TRUE);
INSERT INTO employees VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', '2019-03-20', 1, TRUE);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (502, 'Internal Portal', '2023-05-01', '2024-05-01', 2);

INSERT INTO project_members VALUES (501, 101, 'Lead Architect');
INSERT INTO project_members VALUES (501, 103, 'Backend Developer');
INSERT INTO project_members VALUES (502, 102, 'Project Coordinator');

INSERT INTO project_tasks (project_id, task_description, assigned_to, status, deadline) VALUES (501, 'Setup VPC', 101, 'Completed', '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, deadline) VALUES (501, 'Database Migration', 103, 'In Progress', '2023-11-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, deadline) VALUES (502, 'Requirement Gathering', 102, 'Pending', '2023-06-01 17:00:00');

INSERT INTO employee_profiles (employee_id, bio, skills, linkedin_url, emergency_contact_name) VALUES (101, 'Expert in Cloud', ARRAY['AWS', 'Python', 'Docker'], 'https://linkedin.com/jdoe', 'Alice Doe');
INSERT INTO employee_profiles (employee_id, bio, skills, linkedin_url, emergency_contact_name) VALUES (102, 'HR Specialist', ARRAY['Recruiting', 'Conflict Resolution'], 'https://linkedin.com/jsmith', 'Tom Smith');
INSERT INTO employee_profiles (employee_id, bio, skills, linkedin_url, emergency_contact_name) VALUES (103, 'Full Stack Dev', ARRAY['React', 'Go', 'Postgres'], 'https://linkedin.com/bjohnson', 'Mary Johnson');

INSERT INTO audit_logs (event_type, performed_by, affected_record_id) VALUES ('USER_CREATION', 'admin', 101);
INSERT INTO audit_logs (event_type, performed_by, affected_record_id) VALUES ('USER_CREATION', 'admin', 102);
INSERT INTO audit_logs (event_type, performed_by, affected_record_id) VALUES ('PROJECT_INIT', 'manager', 501);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN creation_reason TEXT;
ALTER TABLE audit_logs ADD COLUMN environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN resignation_date DATE;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN project_objective TEXT;
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN source_module VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN languages_spoken TEXT[];
ALTER TABLE projects ADD COLUMN billing_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE audit_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN hobby_interests TEXT[];
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN internal_reference_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN browser_info VARCHAR(255)