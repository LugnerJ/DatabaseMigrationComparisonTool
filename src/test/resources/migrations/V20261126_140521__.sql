DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000, 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', 'active', 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Database Schema Design', 1, 2, '2023-02-15');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'API Documentation', 2, 1, '2023-03-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN lease_expiry DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE projects ADD COLUMN meeting_frequency_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN revision_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_kitchen BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_test_url TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_spots INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN shift_start_time TIME;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tech_stack_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE employees ADD COLUMN shift_end_time TIME;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN partner_org VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN janitorial_service_days VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;
ALTER TABLE projects ADD COLUMN maintenance_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resource_intensity_level INTEGER;
ALTER TABLE departments ADD COLUMN accessibility_compliant BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN alarm_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE projects ADD COLUMN customer_support_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN service_level_agreement_url TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN fire_extinguisher_count INTEGER;
ALTER TABLE departments ADD COLUMN evacuation_floor_area_sqm INTEGER;
ALTER TABLE employees ADD COLUMN hobby_interests TEXT;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN social_media_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(50)