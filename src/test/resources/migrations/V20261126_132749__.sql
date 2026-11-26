DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS location_zones;
DROP TABLE IF EXISTS security_clearance;
DROP USER IF EXISTS db_admin_user;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INTEGER,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_roles (
    role_id SERIAL PRIMARY KEY,
    role_title VARCHAR(50) NOT NULL,
    min_salary INTEGER,
    max_salary INTEGER,
    access_level INTEGER
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES employee_roles(role_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    deadline DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_in_project VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_affected VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(50)
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(100),
    serial_number VARCHAR(100),
    purchase_date DATE,
    owner_emp_id INTEGER REFERENCES employee_details(emp_id)
);

CREATE TABLE location_zones (
    zone_id SERIAL PRIMARY KEY,
    zone_code VARCHAR(10),
    is_restricted BOOLEAN DEFAULT FALSE
);

CREATE TABLE security_clearance (
    clearance_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    level_code INTEGER,
    valid_until DATE
);

CREATE USER db_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO db_admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT ON employee_details, project_tasks, audit_logs TO service_app_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_roles ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE company_assets ADD COLUMN maintenance_due DATE;
ALTER TABLE location_zones ADD COLUMN zone_description TEXT;
ALTER TABLE security_clearance ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN middle_initial VARCHAR(1);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE company_assets ADD COLUMN asset_value NUMERIC(12, 2);
ALTER TABLE location_zones ADD COLUMN capacity INTEGER;
ALTER TABLE security_clearance ADD COLUMN issued_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN active_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE company_assets ADD COLUMN physical_location VARCHAR(100);
ALTER TABLE location_zones ADD COLUMN security_level INTEGER;
ALTER TABLE security_clearance ADD COLUMN renewal_required BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN bonus_multiplier NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE company_assets ADD COLUMN status VARCHAR(20);
ALTER TABLE location_zones ADD COLUMN supervisor_id INTEGER;
ALTER TABLE security_clearance ADD COLUMN clearance_notes TEXT;
ALTER TABLE departments ADD COLUMN group_code VARCHAR(10);
ALTER TABLE employee_roles ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_role_description TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN manufacturer VARCHAR(100);
ALTER TABLE location_zones ADD COLUMN building_name VARCHAR(100);
ALTER TABLE security_clearance ADD COLUMN verification_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employee_roles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_index INTEGER;
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(50);
ALTER TABLE company_assets ADD COLUMN model_number VARCHAR(100);
ALTER TABLE location_zones ADD COLUMN access_restriction_level INTEGER;
ALTER TABLE security_clearance ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_roles ADD COLUMN requires_certification BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(20);
ALTER TABLE company_assets ADD COLUMN assigned_date DATE;
ALTER TABLE location_zones ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE security_clearance ADD COLUMN approved_by VARCHAR(50)