DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS configuration_settings;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    salary INTEGER DEFAULT 0,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_records(emp_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE system_audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    executed_by VARCHAR(50),
    details TEXT
);

CREATE TABLE configuration_settings (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255),
    updated_at TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON company_departments TO auditor_user;
GRANT SELECT ON employee_records TO auditor_user;
GRANT SELECT ON system_audit_logs TO auditor_user;
GRANT SELECT ON configuration_settings TO auditor_user;

INSERT INTO company_departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO company_departments (dept_id, dept_name, dept_code) VALUES (2, 'Human Resources', 'HR');
INSERT INTO company_departments (dept_id, dept_name, dept_code) VALUES (3, 'Finance', 'FIN');
INSERT INTO company_departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO company_departments (dept_id, dept_name, dept_code) VALUES (5, 'Operations', 'OPS');

INSERT INTO employee_records (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employee_records (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 98000);
INSERT INTO employee_records (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', 2, 75000);
INSERT INTO employee_records (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Alice', 'Brown', 'abrown@corp.com', 3, 85000);
INSERT INTO employee_records (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', 4, 82000);

INSERT INTO system_audit_logs (log_id, event_type, executed_by, details) VALUES (1, 'CREATE_TABLE', 'admin', 'Created base tables structure');
INSERT INTO system_audit_logs (log_id, event_type, executed_by, details) VALUES (2, 'INSERT_DATA', 'admin', 'Populated initial departments');
INSERT INTO system_audit_logs (log_id, event_type, executed_by, details) VALUES (3, 'CREATE_USER', 'admin', 'Created manager and auditor users');

INSERT INTO configuration_settings (config_key, config_value, updated_at) VALUES ('MAX_RETRIES', '5', CURRENT_TIMESTAMP);
INSERT INTO configuration_settings (config_key, config_value, updated_at) VALUES ('TIMEOUT_MS', '30000', CURRENT_TIMESTAMP);
INSERT INTO configuration_settings (config_key, config_value, updated_at) VALUES ('ENABLE_LOGGING', 'true', CURRENT_TIMESTAMP);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN work_location VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN nationality VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN tag_list VARCHAR(255);

ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE system_audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE system_audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE system_audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE system_audit_logs ADD COLUMN referer_url TEXT;
ALTER TABLE system_audit_logs ADD COLUMN resource_path TEXT;
ALTER TABLE system_audit_logs ADD COLUMN payload_size INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN processing_time_ms INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN error_trace TEXT;

ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_contact_emp_id INTEGER;
ALTER TABLE company_departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_email_alias VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;

ALTER TABLE employee_performance ADD COLUMN key_achievements TEXT;
ALTER TABLE employee_performance ADD COLUMN areas_for_improvement TEXT;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_alignment VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN meeting_duration_minutes INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN sign_off_by_employee BOOLEAN;