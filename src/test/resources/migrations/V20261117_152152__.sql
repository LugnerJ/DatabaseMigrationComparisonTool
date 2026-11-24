DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center INTEGER,
    office_location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role VARCHAR(50)
);
CREATE TABLE employee_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    emergency_contact VARCHAR(255),
    salary_grade INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(255),
    PRIMARY KEY (project_id, user_id)
);
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, cost_center, office_location) VALUES ('Engineering', 101, 'Building A');
INSERT INTO departments (name, cost_center, office_location) VALUES ('Human Resources', 102, 'Building B');
INSERT INTO departments (name, cost_center, office_location) VALUES ('Marketing', 103, 'Building C');
INSERT INTO users (username, email, password_hash, role) VALUES ('admin_user', 'admin@corp.com', 'iAmAHighlySecure!Password!1', 'admin');
INSERT INTO users (username, email, password_hash, role) VALUES ('dev_user', 'dev@corp.com', 'iAmAHighlySecure!Password!1', 'staff');
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (1, 'Jane', 'Doe', 1);
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (2, 'John', 'Smith', 1);
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Database Migration', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (1, 'Schema Design', 'Create tables and indices', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting the schema design phase');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences_theme VARCHAR(20) DEFAULT 'dark';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 0;
INSERT INTO departments (name, cost_center, office_location) VALUES ('Legal', 201, 'Floor 5');
INSERT INTO departments (name, cost_center, office_location) VALUES ('Sales', 202, 'Floor 1');
INSERT INTO departments (name, cost_center, office_location) VALUES ('Research', 203, 'Basement');
INSERT INTO users (username, email, password_hash, role) VALUES ('legal_user', 'legal@corp.com', 'iAmAHighlySecure!Password!1', 'legal');
INSERT INTO users (username, email, password_hash, role) VALUES ('sales_user', 'sales@corp.com', 'iAmAHighlySecure!Password!1', 'sales');
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (3, 'Legal', 'Eagle', 4);
INSERT INTO employee_profiles (user_id, first_name, last_name, department_id) VALUES (4, 'Sales', 'Representative', 5);
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Internal Security Audit', 1, 25000.00, 'planned');
INSERT INTO project_tasks (project_id, task_name, description, priority) VALUES (2, 'Review Logs', 'Analyze server access logs', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Audit logs have been pulled');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Compliance Officer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 4, 'Sales Liaison');
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 1;
UPDATE projects SET status = 'in_progress' WHERE status = 'active';
UPDATE users SET is_active = FALSE WHERE username = 'sales_user';
DELETE FROM task_comments WHERE comment_text IS NULL;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN account_created DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employee_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN deleted_by_user_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE departments ADD COLUMN manager_user_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE departments ADD COLUMN hr_contact_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN original_timestamp TIMESTAMP;
ALTER TABLE users ADD COLUMN notification_settings TEXT;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(128);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN architecture_diagram_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mentions_list TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN language_proficiencies TEXT;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE users ADD COLUMN authentication_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN log_file_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN read_by_user_ids TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN steering_contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN display_color_hex VARCHAR(7);
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN version_tag VARCHAR(50)