DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    internal_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    budget_limit NUMERIC(15, 2),
    region_id INTEGER,
    office_location TEXT,
    headcount_target INTEGER
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    role_level INTEGER DEFAULT 1,
    hire_date DATE,
    phone_number VARCHAR(20),
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    address_line_1 TEXT,
    postal_code VARCHAR(10),
    country_code VARCHAR(2),
    emergency_contact_name TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_rank INTEGER DEFAULT 0,
    project_status TEXT DEFAULT 'pending',
    confidentiality_level INTEGER,
    allocated_hours INTEGER,
    description TEXT,
    client_reference_id VARCHAR(50),
    is_template BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    last_audit_date TIMESTAMP WITH TIME ZONE,
    archived_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    notes TEXT,
    review_status TEXT,
    required_skill_level INTEGER,
    dependency_task_id INTEGER,
    created_by_user_id INTEGER,
    estimated_cost_per_hour NUMERIC(12, 2),
    external_provider_id INTEGER
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;

INSERT INTO departments (name, internal_code, manager_name, budget_limit) VALUES ('Engineering', 'ENG01', 'Alice Smith', 500000.00);
INSERT INTO departments (name, internal_code, manager_name, budget_limit) VALUES ('Human Resources', 'HR01', 'Bob Jones', 150000.00);
INSERT INTO departments (name, internal_code, manager_name, budget_limit) VALUES ('Marketing', 'MKT01', 'Charlie Brown', 300000.00);
INSERT INTO departments (name, internal_code, manager_name, budget_limit) VALUES ('Sales', 'SLS01', 'Diana Prince', 450000.00);
INSERT INTO departments (name, internal_code, manager_name, budget_limit) VALUES ('Product', 'PRD01', 'Edward Norton', 600000.00);

INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@company.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@company.com', 'Alice', 'Smith', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('bjones', 'bjones@company.com', 'Bob', 'Jones', 2);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('cbrown', 'cbrown@company.com', 'Charlie', 'Brown', 3);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('dprince', 'dprince@company.com', 'Diana', 'Prince', 4);

INSERT INTO projects (title, owner_id, start_date, priority_rank, project_status) VALUES ('Migration Project', 1, '2023-01-01', 1, 'active');
INSERT INTO projects (title, owner_id, start_date, priority_rank, project_status) VALUES ('Cloud Infrastructure', 2, '2023-02-01', 2, 'planning');
INSERT INTO projects (title, owner_id, start_date, priority_rank, project_status) VALUES ('Recruitment Drive', 3, '2023-03-01', 3, 'active');
INSERT INTO projects (title, owner_id, start_date, priority_rank, project_status) VALUES ('Global Branding', 4, '2023-04-01', 1, 'active');
INSERT INTO projects (title, owner_id, start_date, priority_rank, project_status) VALUES ('Q4 Sales Target', 5, '2023-05-01', 2, 'pending');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1, 'Setup Database', 1, '2023-01-15', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (1, 'Configure Networking', 2, '2023-01-20', 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (2, 'Design Architecture', 2, '2023-02-15', 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (3, 'Screen Candidates', 3, '2023-03-15', 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score) VALUES (4, 'Create Assets', 4, '2023-04-15', 6);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN access_key_id TEXT;
ALTER TABLE user_profiles ADD COLUMN secret_key_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN password_reset_token TEXT;
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN mfa_secret TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE user_profiles ADD COLUMN time_zone TEXT;
ALTER TABLE user_profiles ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN marital_status TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE user_profiles ADD COLUMN permanent_address TEXT;
ALTER TABLE user_profiles ADD COLUMN city TEXT;
ALTER TABLE user_profiles ADD COLUMN state_province TEXT;
ALTER TABLE user_profiles ADD COLUMN country TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN slack_channel TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE projects ADD COLUMN team_capacity_factor NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN review_frequency TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_project_code TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE projects ADD COLUMN sector TEXT;
ALTER TABLE projects ADD COLUMN location_focus TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_end_date DATE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN internal_billing_code TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_logged INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment TEXT;
ALTER TABLE project_tasks ADD COLUMN release_version TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN is_subsidiary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE departments ADD COLUMN company_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE departments ADD COLUMN vat_number TEXT;
ALTER TABLE departments ADD COLUMN registration_date DATE;
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE departments ADD COLUMN social_media_link TEXT;
ALTER TABLE departments ADD COLUMN vision_statement TEXT;
ALTER TABLE departments ADD COLUMN core_values TEXT[];
ALTER TABLE departments ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_id INTEGER;
ALTER TABLE departments ADD COLUMN iso_certified BOOLEAN DEFAULT FALSE