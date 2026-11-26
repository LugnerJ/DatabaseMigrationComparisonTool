DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INTEGER,
    location_city VARCHAR(100),
    budget NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    priority_score FLOAT,
    complexity_level VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', '2019-11-05', 95000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, location_city, budget) VALUES (10, 'Engineering', 3, 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, location_city, budget) VALUES (20, 'Marketing', 2, 'San Francisco', 2500000.00);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status, priority, description) VALUES (100, 'Cloud Migration', 10, '2023-01-01', '2024-01-01', 'In Progress', 1, 'Migrating on-prem to cloud infrastructure');
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status, priority, description) VALUES (101, 'Market Research', 20, '2023-06-01', '2023-12-01', 'Active', 2, 'Analysis of regional market trends');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority_score) VALUES (1, 100, 'Setup VPC', 1, '2023-02-01', 9.5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority_score) VALUES (2, 100, 'Data Migration', 3, '2023-05-01', 8.2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority_score) VALUES (3, 101, 'Survey Design', 2, '2023-07-15', 7.0);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_province VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(20, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(20, 2);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_reasoning TEXT;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN compliance_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurring_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN next_run_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN integration_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN skill_requirement_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN revision_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workspace_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN lock_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN locking_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_sync_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN extended_deadline TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN impact_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN mitigation_strategy TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN search_keywords TEXT;
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN has_attachments BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN mention_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN share_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN print_ready BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN export_permission BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN masked_view_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN auto_delete_after_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN migration_batch_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_rules_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN schema_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment_code VARCHAR(20)