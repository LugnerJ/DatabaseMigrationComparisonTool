DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS guest_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(10) UNIQUE,
    head_of_department VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    permission_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    role_id INTEGER REFERENCES roles(id),
    salary INTEGER,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(100),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_details(id),
    project_id INTEGER REFERENCES projects(id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_description TEXT,
    severity INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_trails (
    trail_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    record_id INTEGER,
    operation_type VARCHAR(10),
    changed_by VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_logs TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_trails TO application_admin;

GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_milestones TO guest_user;
GRANT SELECT ON roles TO guest_user;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE employee_details ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_details ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(11);

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN platform_used VARCHAR(50);

ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active_branch BOOLEAN DEFAULT TRUE;

ALTER TABLE system_logs ADD COLUMN module_affected VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN user_id_involved INTEGER;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN error_code INTEGER;
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE system_logs ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN resolution_notes TEXT;
ALTER TABLE system_logs ADD COLUMN log_priority VARCHAR(10);