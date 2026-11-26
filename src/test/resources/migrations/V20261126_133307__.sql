DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS read_only_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER
);
CREATE TABLE company_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY REFERENCES company_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(department_id),
    salary NUMERIC(15, 2),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES company_users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES company_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building B', 102);
INSERT INTO company_users (username, email) VALUES ('admin_root', 'admin@corp.com');
INSERT INTO company_users (username, email) VALUES ('jdoe', 'jdoe@corp.com');
INSERT INTO employee_details (employee_id, first_name, last_name, dept_id, salary, hire_date) VALUES (2, 'John', 'Doe', 1, 85000.00, '2023-01-15');
INSERT INTO projects (project_name, manager_id, start_date, status) VALUES ('Cloud Migration', 1, '2024-01-01', 'active');
INSERT INTO project_tasks (project_id, description, priority) VALUES (1, 'Set up AWS environment', 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN qualification VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE company_users ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE company_users ADD COLUMN lockout_count INTEGER DEFAULT 0;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN address_line1 VARCHAR(200);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE company_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(50);
ALTER TABLE company_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE company_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_group_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN executive_sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN productivity_index NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN wing_name VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE company_users ADD COLUMN session_timeout INTEGER;
ALTER TABLE company_users ADD COLUMN security_question_hash VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN visa_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidentiality_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE company_users ADD COLUMN identity_provider_id VARCHAR(100);
ALTER TABLE company_users ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN home_country VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN ci_cd_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE company_users ADD COLUMN biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE company_users ADD COLUMN sso_only BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN source_code_repo_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_hours_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN peak_period_availability BOOLEAN DEFAULT TRUE;