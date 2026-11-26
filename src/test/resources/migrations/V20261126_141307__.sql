DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_code INTEGER,
    floor_number SMALLINT,
    internal_phone VARCHAR(20)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_manager BOOLEAN,
    ssn_last_four VARCHAR(4),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT,
    tags TEXT[]
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    work_date DATE,
    hours_worked NUMERIC(5, 2),
    task_description TEXT,
    is_billable BOOLEAN,
    approval_status VARCHAR(20),
    last_updated_by VARCHAR(50),
    entry_created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP,
    estimated_hours NUMERIC(10, 2),
    actual_hours_consumed NUMERIC(10, 2),
    performance_rating INTEGER,
    comments TEXT,
    is_current BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON work_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON work_logs TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE departments ADD COLUMN internal_memo TEXT;
ALTER TABLE departments ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE departments ADD COLUMN risk_factor INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;

ALTER TABLE work_logs ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE work_logs ADD COLUMN travel_expenses NUMERIC(10, 2);
ALTER TABLE work_logs ADD COLUMN client_meeting_id INTEGER;
ALTER TABLE work_logs ADD COLUMN gps_coordinates VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN system_log_source VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN daily_capacity_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN primary_skill_used VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN secondary_assignment_id INTEGER;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 85000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Phoenix Migration', 'Active', 1);
INSERT INTO work_logs (emp_id, project_id, hours_worked) VALUES (1, 1, 8.5);
INSERT INTO project_assignments (emp_id, project_id, role_assigned) VALUES (1, 1, 'Lead Architect');