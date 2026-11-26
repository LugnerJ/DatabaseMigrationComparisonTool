DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS security_audit_logs;
DROP TABLE IF EXISTS access_control_groups;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS hr_admin;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    is_active BOOLEAN
);

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_dept_id INTEGER,
    dept_name VARCHAR(255),
    cost_center_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    hire_date DATE,
    salary_grade INTEGER,
    job_title VARCHAR(150),
    status VARCHAR(50),
    remote_eligible BOOLEAN
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    review_date DATE,
    technical_score INTEGER,
    soft_skills_score INTEGER,
    manager_comments TEXT,
    overall_rating INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    priority_level VARCHAR(20)
);

CREATE TABLE security_audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    actor_id INTEGER,
    target_object VARCHAR(100),
    execution_time TIMESTAMP,
    success_status BOOLEAN,
    ip_address VARCHAR(45)
);

CREATE TABLE access_control_groups (
    group_id INTEGER PRIMARY KEY,
    group_name VARCHAR(100),
    permission_level VARCHAR(50),
    description TEXT
);

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employee_records TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_admin;
GRANT SELECT ON department_hierarchy TO hr_admin;
GRANT SELECT ON office_locations TO hr_admin;
GRANT SELECT ON project_assignments TO hr_admin;

GRANT SELECT ON employee_records TO manager_role;
GRANT SELECT, INSERT ON employee_performance TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON employee_records TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON department_hierarchy TO analyst_user;

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_records ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN certification_code VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN office_id INTEGER;
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN social_security_number_mask VARCHAR(20);

ALTER TABLE department_hierarchy ADD COLUMN region VARCHAR(100);
ALTER TABLE department_hierarchy ADD COLUMN head_of_department VARCHAR(200);
ALTER TABLE department_hierarchy ADD COLUMN operational_hours_start TIME;
ALTER TABLE department_hierarchy ADD COLUMN operational_hours_end TIME;
ALTER TABLE department_hierarchy ADD COLUMN internal_phone_extension VARCHAR(20);
ALTER TABLE department_hierarchy ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN mailing_address TEXT;
ALTER TABLE department_hierarchy ADD COLUMN parking_spaces_count INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN safety_rating_index INTEGER;
ALTER TABLE department_hierarchy ADD COLUMN is_remote_friendly BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN tech_stack_primary VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN tech_stack_secondary VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN sprint_frequency_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN quality_assurance_lead_id INTEGER;

ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(10, 8);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(11, 8);
ALTER TABLE office_locations ADD COLUMN capacity INTEGER;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN security_guard_phone VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN;
ALTER TABLE office_locations ADD COLUMN has_gym BOOLEAN;
ALTER TABLE office_locations ADD COLUMN ventilation_system_type VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN cleaning_service_provider VARCHAR(200);
ALTER TABLE office_locations ADD COLUMN lease_expiration_date DATE;