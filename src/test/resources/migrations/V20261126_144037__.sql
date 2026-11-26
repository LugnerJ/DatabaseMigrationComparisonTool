DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    head_count INTEGER DEFAULT 0
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    hire_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    salary INTEGER,
    office_floor INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_logged INTEGER DEFAULT 0,
    comments TEXT,
    approval_status VARCHAR(20) DEFAULT 'pending'
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000, 'New York');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 250000, 'London');
INSERT INTO users (username, email, full_name, department_id, salary) VALUES ('john_doe', 'john@example.com', 'John Doe', 1, 95000);
INSERT INTO users (username, email, full_name, department_id, salary) VALUES ('jane_smith', 'jane@example.com', 'Jane Smith', 2, 88000);
INSERT INTO projects (title, description, start_date, status, manager_id) VALUES ('Alpha', 'Core System', '2023-01-01', 'active', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, assigned_to) VALUES (1, 'Setup DB', 'Initialize schemas', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, assigned_to) VALUES (1, 'CI/CD', 'Setup pipelines', 2);
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (task_id, user_id, hours_logged, comments) VALUES (1, 1, 10, 'Completed successfully');
INSERT INTO project_assignments (task_id, user_id, hours_logged, comments) VALUES (2, 2, 5, 'In progress');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SLS', 150000, 'Berlin');
INSERT INTO departments (name, code, budget, location_city) VALUES ('HR', 'HRM', 100000, 'Tokyo');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Finance', 'FIN', 300000, 'Paris');
INSERT INTO users (username, email, full_name, salary) VALUES ('bob_ross', 'bob@example.com', 'Bob Ross', 70000);
INSERT INTO users (username, email, full_name, salary) VALUES ('alice_wonder', 'alice@example.com', 'Alice Wonder', 75000);
INSERT INTO projects (title, status, priority) VALUES ('Beta', 'on-hold', 2);
INSERT INTO projects (title, status, priority) VALUES ('Gamma', 'finished', 3);
INSERT INTO projects (title, status, priority) VALUES ('Delta', 'active', 1);
INSERT INTO projects (title, status, priority) VALUES ('Epsilon', 'planned', 2);
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Market Research');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Finalize Budget');
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Update UI');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Review competitors');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Approve expenses');
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Deployment');
ALTER TABLE users ADD COLUMN active_status VARCHAR(20) DEFAULT 'employed';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_mail_index VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_type VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN business_impact_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE project_assignments ADD COLUMN resource_cost_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_complexity_score INTEGER;
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN daily_standup_attended BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN biometric_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE departments ADD COLUMN local_currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN billable_hours_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tech_stack_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN task_submission_id VARCHAR(100);
ALTER TABLE users ADD COLUMN dietary_requirements VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_adjustment_reason TEXT;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN archiving_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN site_manager_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_location_lat NUMERIC(9, 6);
ALTER TABLE project_assignments ADD COLUMN work_location_lon NUMERIC(9, 6);
ALTER TABLE users ADD COLUMN retirement_plan_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_resource_tag VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN onboarding_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN incident_report_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_hardware_serial VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN activity_log_summary TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN assigned_seat_id VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_satisfaction_rating INTEGER DEFAULT 5;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_charter_doc_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN cross_functional_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable_client_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_maintenance_schedule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN training_cert_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_comment_id VARCHAR(100);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN deployment_frequency_per_month INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_audit_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN primary_skill_set VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN final_output_url VARCHAR(500);
ALTER TABLE users ADD COLUMN employee_id_string VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type_enum VARCHAR(50);
ALTER TABLE departments ADD COLUMN emergency_exit_plan_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_cost_usd NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER DEFAULT 40;
ALTER TABLE project_assignments ADD COLUMN overtime_hours_reported INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN access_control_list_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_velocity_impact INTEGER;
ALTER TABLE project_members ADD COLUMN buddy_assigned_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_multiplier NUMERIC(3, 2) DEFAULT 1.00;