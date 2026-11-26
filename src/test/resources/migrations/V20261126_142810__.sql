DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_user_01;
DROP USER IF EXISTS project_user_02;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER project_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_code VARCHAR(50),
    head_of_dept VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    contract_type VARCHAR(20),
    status_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept_id INTEGER REFERENCES departments(dept_id),
    project_lead VARCHAR(100),
    budget_allocated INTEGER,
    currency_code VARCHAR(3),
    phase_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline DATE,
    estimated_hours INTEGER,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    completion_percentage INTEGER,
    is_critical BOOLEAN,
    reviewer_name VARCHAR(100),
    category VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN,
    resource_cost_center VARCHAR(50),
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT manager_role TO project_user_01;
GRANT analyst_role TO project_user_02;
INSERT INTO departments (dept_id, dept_name, location_city) VALUES (1, 'Engineering', 'Berlin');
INSERT INTO departments (dept_id, dept_name, location_city) VALUES (2, 'Marketing', 'Munich');
INSERT INTO employees (emp_id, first_name, last_name, dept_id) VALUES (101, 'Alice', 'Smith', 1);
INSERT INTO employees (emp_id, first_name, last_name, dept_id) VALUES (102, 'Bob', 'Jones', 2);
INSERT INTO projects (project_id, project_name, assigned_dept_id) VALUES (1001, 'Cloud Migration', 1);
INSERT INTO projects (project_id, project_name, assigned_dept_id) VALUES (1002, 'Brand Launch', 2);
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5001, 1001, 'Setup Database Cluster');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5002, 1001, 'Data Migration Script');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5003, 1002, 'Design Social Campaign');
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (5004, 1002, 'Draft Press Release');
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (9001, 1001, 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id) VALUES (9002, 1002, 102);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_delegated BOOLEAN;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN social_security_no VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_assignments ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN residence_permit VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_hours TEXT;
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN maintenance_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_no VARCHAR(30);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN software_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(50);
ALTER TABLE departments ADD COLUMN evacuation_route VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN storage_bucket_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN container_image_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN authentication_key VARCHAR(64);
ALTER TABLE employees ADD COLUMN office_station_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN power_grid_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_body_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN source_code_branch VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN encryption_protocol VARCHAR(20)