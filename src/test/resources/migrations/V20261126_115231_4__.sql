DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    role_title VARCHAR(100),
    hired_date DATE NOT NULL,
    salary_grade INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mgr', 'bob@example.com', 2);
INSERT INTO projects (name, budget, manager_id) VALUES ('Alpha System', 100000.00, 2);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration started');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Approved');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO team_members (user_id, hired_date) VALUES (1, '2023-01-01');
INSERT INTO team_members (user_id, hired_date) VALUES (2, '2022-06-15');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE team_members ADD COLUMN full_time BOOLEAN;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE team_members ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN valid_until DATE;
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE team_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN archived BOOLEAN;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_method VARCHAR(50);
ALTER TABLE team_members ADD COLUMN payroll_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN original_content_snapshot TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE team_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN metadata_info TEXT;
ALTER TABLE project_assignments ADD COLUMN team_group_id INTEGER;
ALTER TABLE team_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(256);
ALTER TABLE task_comments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN assigned_by_user_id INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target VARCHAR(255);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE team_members ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN partner_org_id INTEGER;
ALTER TABLE users ADD COLUMN alias_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mentions_users TEXT;
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN;
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(50)