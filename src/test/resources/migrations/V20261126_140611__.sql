DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences JSON
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_title VARCHAR(100),
    hired_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 'SF');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000.00, 'CHI');
INSERT INTO departments (department_name, budget, location_code) VALUES ('HR', 100000.00, 'NYC');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Legal', 200000.00, 'DC');

INSERT INTO users (username, email, dept_id, preferences) VALUES ('alice_dev', 'alice@company.com', 1, '{"theme": "dark"}');
INSERT INTO users (username, email, dept_id, preferences) VALUES ('bob_mkt', 'bob@company.com', 2, '{"theme": "light"}');
INSERT INTO users (username, email, dept_id, preferences) VALUES ('charlie_sales', 'charlie@company.com', 3, '{"theme": "dark"}');
INSERT INTO users (username, email, dept_id, preferences) VALUES ('diana_hr', 'diana@company.com', 4, '{"theme": "blue"}');
INSERT INTO users (username, email, dept_id, preferences) VALUES ('edward_legal', 'edward@company.com', 5, '{"theme": "high-contrast"}');

INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Migration A', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Cloud Infra', '2023-02-01', '2023-11-30', 2, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority_level, status) VALUES ('Security Audit', '2023-03-01', '2023-06-30', 1, 'Planning');

INSERT INTO tasks (project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (1, 'Initial Schema', 1, '2023-05-01', 100);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (1, 'Data Mapping', 1, '2023-06-01', 50);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (2, 'Load Balancer', 1, '2023-07-01', 20);
INSERT INTO tasks (project_id, task_name, assigned_to, due_date, completion_percentage) VALUES (3, 'Review Logs', 5, '2023-05-15', 0);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Completed initial migration schema.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Still working on the data mapping layer.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Network latency issues noted.');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 5);

ALTER TABLE users ADD COLUMN hire_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE team_members ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN response_to_id INTEGER REFERENCES task_comments(id);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN social_security_hash TEXT;
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE team_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE team_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocking_issue_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN training_completion_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE tasks ADD COLUMN developer_notes TEXT;
ALTER TABLE team_members ADD COLUMN project_allocation_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN actual_end_date TIMESTAMP;
ALTER TABLE team_members ADD COLUMN skill_set_tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE users ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN custom_priority_index INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE users ADD COLUMN identity_provider_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE team_members ADD COLUMN tenure_in_years INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_notes TEXT;
ALTER TABLE users ADD COLUMN temporary_access_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_zone_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE team_members ADD COLUMN background_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN visitor_access_policy TEXT;
ALTER TABLE users ADD COLUMN security_question_answer_hash TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automated_test_coverage_percent INTEGER;
ALTER TABLE team_members ADD COLUMN mentor_id INTEGER REFERENCES team_members(id);
ALTER TABLE departments ADD COLUMN business_hours_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN public_profile_visibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN blocker_comment TEXT;
ALTER TABLE team_members ADD COLUMN equipment_issued_list TEXT;
ALTER TABLE departments ADD COLUMN security_level_code INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE team_members ADD COLUMN career_path_trajectory VARCHAR(100);