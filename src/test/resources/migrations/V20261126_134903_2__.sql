DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    role_description VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(20) UNIQUE NOT NULL,
    location_city VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    established_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER,
    project_owner_id INTEGER,
    status_code VARCHAR(50) DEFAULT 'PLANNING'
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    salary_base NUMERIC(12, 2),
    is_full_time BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_assigned VARCHAR(100),
    hours_allocated NUMERIC(8, 2),
    is_lead BOOLEAN DEFAULT FALSE
);
INSERT INTO roles (role_id, role_name, role_description) VALUES (1, 'Manager', 'Oversees projects and staff');
INSERT INTO roles (role_id, role_name, role_description) VALUES (2, 'Developer', 'Writes production code');
INSERT INTO roles (role_id, role_name, role_description) VALUES (3, 'Analyst', 'Evaluates project performance');
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_limit) VALUES (1, 'Engineering', 'ENG-001', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget_limit) VALUES (2, 'Analytics', 'ANA-002', 'London', 300000.00);
INSERT INTO projects (project_id, project_title, start_date, priority_level) VALUES (101, 'Data Migration Alpha', '2023-01-01', 1);
INSERT INTO projects (project_id, project_title, start_date, priority_level) VALUES (102, 'System Optimization Beta', '2023-06-01', 2);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, dept_id, role_id, salary_base) VALUES (1, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 1, 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, dept_id, role_id, salary_base) VALUES (2, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 2, 3, 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, dept_id, role_id, salary_base) VALUES (3, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2022-11-10', 1, 2, 85000.00);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, hours_allocated) VALUES (1, 3, 101, 'Frontend Lead', 40.00);
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_assigned, hours_allocated) VALUES (2, 2, 102, 'Reporting Analyst', 20.00);
GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON roles TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN compliance_level VARCHAR(10);
ALTER TABLE roles ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE roles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN completion_percentage SET DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN storage_bucket_url TEXT;
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE roles ADD COLUMN minimum_training_hours INTEGER;
ALTER TABLE roles ADD COLUMN clearance_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(30);
ALTER TABLE employees ALTER COLUMN office_building_code SET DEFAULT 'MAIN';
ALTER TABLE employees ALTER COLUMN parking_spot_number SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN security_classification SET DEFAULT 'PUBLIC';
ALTER TABLE departments ALTER COLUMN audit_cycle_months SET DEFAULT 12;
ALTER TABLE roles ALTER COLUMN clearance_required SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN manager_approval_status SET DEFAULT 'PENDING';
ALTER TABLE project_assignments ALTER COLUMN resource_type SET DEFAULT 'HUMAN';
ALTER TABLE employees ADD COLUMN skill_set_array VARCHAR(100)[];
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN estimated_roi NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE roles ADD COLUMN benefits_tier INTEGER;
ALTER TABLE roles ADD COLUMN union_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cross_functional_tag VARCHAR(50);
ALTER TABLE employees ALTER COLUMN preferred_language SET DEFAULT 'English';
ALTER TABLE projects ALTER COLUMN target_market SET DEFAULT 'Global';
ALTER TABLE departments ALTER COLUMN cost_center_id SET DEFAULT 'GEN-000';
ALTER TABLE roles ALTER COLUMN benefits_tier SET DEFAULT 1;
ALTER TABLE roles ALTER COLUMN union_eligible SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN cross_functional_tag SET DEFAULT 'NONE';
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid_access VARCHAR(50);
ALTER TABLE roles ADD COLUMN mandatory_refresher_date DATE;
ALTER TABLE roles ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE employees ALTER COLUMN laptop_asset_tag SET DEFAULT 'TBD';
ALTER TABLE projects ALTER COLUMN stakeholder_name SET DEFAULT 'Unassigned';
ALTER TABLE departments ALTER COLUMN floor_number SET DEFAULT 1;
ALTER TABLE roles ALTER COLUMN risk_rating SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN remote_work_status SET DEFAULT 'OFFICE';
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dental_plan_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(18, 2);
ALTER TABLE departments ADD COLUMN security_access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_system_alias VARCHAR(50);
ALTER TABLE roles ADD COLUMN retirement_plan_eligible BOOLEAN;
ALTER TABLE roles ADD COLUMN sabbatical_after_years INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE employees ALTER COLUMN dental_plan_type SET DEFAULT 'Standard';
ALTER TABLE projects ALTER COLUMN sustainability_score SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN security_access_level SET DEFAULT 'LEVEL_1';
ALTER TABLE roles ALTER COLUMN retirement_plan_eligible SET DEFAULT TRUE;
ALTER TABLE roles ALTER COLUMN sabbatical_after_years SET DEFAULT 7;
ALTER TABLE project_assignments ALTER COLUMN overtime_eligible SET DEFAULT FALSE;