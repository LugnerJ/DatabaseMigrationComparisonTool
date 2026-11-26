DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS john_doe;
DROP ROLE IF EXISTS jane_smith;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER john_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER jane_smith WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO john_doe;
GRANT developer_role TO jane_smith;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 75000);
INSERT INTO projects (project_name, start_date, status) VALUES ('Cloud Migration', '2023-01-01', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 2, 'Setup VPC', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure security groups are locked down.');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN task_description SET DEFAULT 'No description provided';
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_country VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_rate_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN platform_target VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN task_completion_bonus NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN marketing_focus VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE tasks ADD COLUMN bug_id_reference VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_score INTEGER;
ALTER TABLE departments ADD COLUMN sub_unit_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_assignment BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN accounting_department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_funding_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE tasks ADD COLUMN peer_review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN encryption_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN automated_testing_results TEXT;
ALTER TABLE task_comments ADD COLUMN metadata_log TEXT;
ALTER TABLE project_assignments ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN payroll_bank_account_last_four VARCHAR(4);
ALTER TABLE tasks ADD COLUMN effort_estimate_minutes INTEGER;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN performance_bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN word_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_reason_text TEXT;
ALTER TABLE task_comments ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN contract_expiry_date DATE;
ALTER TABLE departments ADD COLUMN zone_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_service_vendor VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status VARCHAR(20)