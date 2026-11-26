DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS audit_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    rank_level INTEGER DEFAULT 1,
    performance_rating NUMERIC(3, 2),
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    budget_allocated INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    assigned_at DATE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_message TEXT,
    severity_level VARCHAR(20),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

GRANT SELECT, INSERT ON project_logs TO audit_user;
GRANT SELECT ON projects TO audit_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE employees ADD COLUMN office_building_code INTEGER;
ALTER TABLE employees ADD COLUMN desk_number INTEGER;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN tech_stack_primary VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack_secondary VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN project_scope_summary TEXT;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN hr_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN external_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN parking_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN weekly_billing_rate INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_off_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN exit_interview_completed BOOLEAN DEFAULT FALSE;

ALTER TABLE project_logs ADD COLUMN system_origin VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN machine_hostname VARCHAR(255);
ALTER TABLE project_logs ADD COLUMN request_id UUID;
ALTER TABLE project_logs ADD COLUMN user_triggered_action VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_logs ADD COLUMN browser_agent TEXT;
ALTER TABLE project_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE project_logs ADD COLUMN data_payload_size INTEGER;
ALTER TABLE project_logs ADD COLUMN error_code INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Development', 'Building A', 500000);
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@company.com');
INSERT INTO projects (project_name, status) VALUES ('Alpha', 'In Progress');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_logs (project_id, log_message) VALUES (1, 'System initialized');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO audit_user;