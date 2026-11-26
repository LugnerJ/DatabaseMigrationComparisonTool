DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS hr_admin;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    region_code VARCHAR(10),
    building_capacity INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_id INTEGER,
    manager_id INTEGER,
    dept_code VARCHAR(50) UNIQUE,
    cost_center VARCHAR(50),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    status VARCHAR(50),
    ssn_hash VARCHAR(512),
    access_level INTEGER DEFAULT 1
);

CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_name VARCHAR(255),
    objective_achievement_score INTEGER,
    technical_skill_score INTEGER,
    soft_skill_score INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_id VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    ip_address VARCHAR(45)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    role_on_project VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO hr_admin;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN sub_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN street_address VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN timezone_offset INTERVAL;
ALTER TABLE office_locations ADD COLUMN security_level VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN cafeteria_available BOOLEAN DEFAULT TRUE;
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE office_locations ADD COLUMN has_ev_charging BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN internet_provider VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN last_renovation_date DATE;
ALTER TABLE office_locations ADD COLUMN fire_alarm_system_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN tech_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN total_estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN external_contractor_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN application_version VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN host_name VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE audit_logs ADD COLUMN affected_rows INTEGER;
ALTER TABLE audit_logs ADD COLUMN sql_query_subset TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_readiness_level VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN peers_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN performance_improvement_plan_active BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN pips_end_date DATE;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN peer_reviewers_list TEXT[];
ALTER TABLE employee_performance ADD COLUMN confidential_notes TEXT