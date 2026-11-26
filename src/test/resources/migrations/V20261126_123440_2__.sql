DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS department_details;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS staff_members;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS organization_units;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS auditor_user;
CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    established_date DATE
);
CREATE TABLE staff_members (
    staff_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    email_address VARCHAR(255),
    hire_date DATE,
    unit_id INTEGER REFERENCES organization_units(unit_id)
);
CREATE TABLE company_assets (
    asset_id INTEGER PRIMARY KEY,
    asset_name VARCHAR(255),
    acquisition_cost NUMERIC(15, 2),
    last_service_date DATE
);
CREATE TABLE project_data (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN
);
CREATE TABLE department_details (
    dept_id INTEGER PRIMARY KEY,
    dept_code VARCHAR(50),
    dept_head_id INTEGER REFERENCES staff_members(staff_id),
    operating_hours VARCHAR(100)
);
CREATE TABLE employee_roles (
    role_id INTEGER PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    title_name VARCHAR(100),
    grade_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    task_description TEXT,
    assigned_staff_id INTEGER REFERENCES staff_members(staff_id),
    priority_level INTEGER
);
CREATE TABLE audit_trails (
    log_id INTEGER PRIMARY KEY,
    event_time TIMESTAMP,
    actor_name VARCHAR(255),
    action_performed TEXT,
    record_reference VARCHAR(255)
);
CREATE TABLE inventory_logs (
    log_id INTEGER PRIMARY KEY,
    asset_id INTEGER REFERENCES company_assets(asset_id),
    change_type VARCHAR(50),
    quantity_delta INTEGER,
    processed_by VARCHAR(100)
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES department_details(dept_id),
    resource_name VARCHAR(255),
    availability_status BOOLEAN
);
CREATE TABLE employee_performance (
    perf_id INTEGER PRIMARY KEY,
    staff_id INTEGER REFERENCES staff_members(staff_id),
    review_date DATE,
    rating_score INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    staff_id INTEGER REFERENCES staff_members(staff_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organization_units TO manager_role;
GRANT SELECT, INSERT, UPDATE ON staff_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_assets TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_data TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_roles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON inventory_logs TO manager_role;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON audit_trails TO auditor_user;
GRANT SELECT ON project_data TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT manager_role TO analyst_user;
ALTER TABLE staff_members ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_data ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_data ADD COLUMN client_reference VARCHAR(255);
ALTER TABLE company_assets ADD COLUMN maintenance_notes TEXT;
ALTER TABLE company_assets ADD COLUMN current_value NUMERIC(15, 2);
ALTER TABLE organization_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organization_units ADD COLUMN site_manager VARCHAR(255);
ALTER TABLE department_details ADD COLUMN internal_phone_ext VARCHAR(10);
ALTER TABLE department_details ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employee_roles ADD COLUMN salary_band NUMERIC(15, 2);
ALTER TABLE employee_roles ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE audit_trails ADD COLUMN status_code INTEGER;
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
ALTER TABLE inventory_logs ADD COLUMN transaction_ref VARCHAR(100);
ALTER TABLE inventory_logs ADD COLUMN reason_code VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50)