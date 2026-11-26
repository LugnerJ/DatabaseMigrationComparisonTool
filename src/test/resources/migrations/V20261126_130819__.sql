DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(150),
    contact_phone VARCHAR(50),
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    client_name VARCHAR(255),
    documentation_url VARCHAR(500),
    risk_assessment_score INTEGER,
    last_updated TIMESTAMP
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    hours_logged INTEGER DEFAULT 0,
    comments TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_details TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO departments (name, location_city, budget) VALUES ('Engineering', 'Berlin', 500000);
INSERT INTO departments (name, location_city, budget) VALUES ('Marketing', 'Munich', 250000);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000, 'Senior Developer');
INSERT INTO employee_details (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000, 'Junior Developer');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Migration A', 'Active', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Migration B', 'Planning', 2);
INSERT INTO project_metadata (project_id, client_name, risk_assessment_score) VALUES (1, 'Client X', 5);
INSERT INTO project_tasks (task_title, project_id, assigned_to, estimated_hours) VALUES ('Setup Database', 1, 1, 10);
INSERT INTO project_tasks (task_title, project_id, assigned_to, estimated_hours) VALUES ('Write Migrations', 1, 2, 20);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (1, 1, 8);
INSERT INTO project_assignments (task_id, employee_id, hours_logged) VALUES (2, 2, 15);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employee_details ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN bio TEXT;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_factor REAL;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers_found BOOLEAN;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN region_focus VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN audit_log_id INTEGER;
ALTER TABLE project_members ADD COLUMN weekly_hours_limit INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(500);
ALTER TABLE project_metadata ADD COLUMN audit_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employee_details(employee_id);
ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN payment_processed BOOLEAN;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN last_compliance_check DATE;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN global_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_level INTEGER;
ALTER TABLE project_members ADD COLUMN contribution_ratio REAL;
ALTER TABLE employee_details ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN data_retention_policy VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN revision_history_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN training_completion_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE project_metadata ADD COLUMN archival_date DATE;
ALTER TABLE project_assignments ADD COLUMN manager_comment_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employee_details(employee_id)