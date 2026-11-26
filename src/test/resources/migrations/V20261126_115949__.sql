DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS audit_log_entries;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_name VARCHAR(255),
    fiscal_year_start DATE,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    cost_center_code VARCHAR(20),
    head_of_department VARCHAR(100),
    established_date DATE
);

CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    base_salary NUMERIC(12, 2),
    is_contractor BOOLEAN
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    estimated_budget NUMERIC(15, 2),
    priority_level INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(proj_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_assignment VARCHAR(50),
    start_date DATE,
    end_date DATE
);

CREATE TABLE audit_log_entries (
    entry_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    user_performed VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

ALTER TABLE departments ADD COLUMN internal_routing_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN site_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN remote_connection_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;

ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN allergies TEXT;
ALTER TABLE employee_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN language_spoken_primary VARCHAR(30);
ALTER TABLE employee_profiles ADD COLUMN language_spoken_secondary VARCHAR(30);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;

ALTER TABLE project_milestones ADD COLUMN requires_external_review BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN reviewer_assigned_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN status_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN submission_date DATE;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;

ALTER TABLE audit_log_entries ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_log_entries ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log_entries ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_log_entries ADD COLUMN request_method VARCHAR(10);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;