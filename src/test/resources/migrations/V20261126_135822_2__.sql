DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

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
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Chicago', 300000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, 90000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 1, 75000);

INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Brand Refresh', '2023-06-01', '2023-11-30', 2, 3);
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id) VALUES ('Audit 2024', '2023-10-01', '2024-03-31', 1, 4);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, status) VALUES (1, 'Setup AWS environment', 40, 'Completed');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status) VALUES (1, 'Migrate databases', 120, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status) VALUES (2, 'Design new logo', 60, 'Not Started');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, status) VALUES (3, 'Review ledger records', 200, 'Not Started');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 5, 'QA Engineer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'Lead Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_priority_score FLOAT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN skill_requirement_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_approval BOOLEAN;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN work_location_city VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN hr_contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating FLOAT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN public_facing_site VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN executive_sponsor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_deployment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shadow_role_assignment BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_band_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_impact_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_access_allowed BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN manual_intervention_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_cleared BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN capacity_utilization_percent FLOAT;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_hashed VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE projects ADD COLUMN archivation_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN biometric_id_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_owner_org VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_location_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_control_policy VARCHAR(255);
ALTER TABLE projects ADD COLUMN legal_hold_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN branding_template_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_collaboration_allowed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN client_visibility_level INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN infrastructure_tier INTEGER;
ALTER TABLE projects ADD COLUMN project_visibility_settings VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_source_system VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_expiration_date DATE;
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE projects ADD COLUMN project_data_retention_period_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_zone_normalization BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN task_authorization_code VARCHAR(50)