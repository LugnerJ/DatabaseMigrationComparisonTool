DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    profile_data TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(id),
    description TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(id),
    project_id INTEGER NOT NULL REFERENCES projects(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE users TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_members TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO editor_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO editor_user;
GRANT SELECT ON TABLE users TO editor_user;
GRANT SELECT ON TABLE departments TO editor_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('john_doe', 'john@example.com', 1, 'John', 'Doe');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('jane_smith', 'jane@example.com', 2, 'Jane', 'Smith');
INSERT INTO projects (name, budget, start_date, end_date, manager_id, description) VALUES ('Cloud Migration', 50000.00, '2023-01-01', '2023-12-31', 1, 'Migrate servers to cloud');
INSERT INTO projects (name, budget, start_date, end_date, manager_id, description) VALUES ('Annual Review', 10000.00, '2023-06-01', '2023-06-30', 2, 'Conduct annual employee review');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Setup Database', 1, 20);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Configure Networking', 2, 15);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 2, 'Prepare Survey', 1, 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Database initialized successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Networking firewall rules applied.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Survey sent to all employees.');
INSERT INTO project_assignments (task_id, project_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (3, 2);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN status_updated_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE users ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_factor REAL;
ALTER TABLE task_comments ADD COLUMN sentiment_score REAL;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE users ADD COLUMN active_session_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_by_user_id INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE task_comments ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_at TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_version INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_weight REAL;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN interaction_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE users ADD COLUMN access_level_id INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE task_comments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_task_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN comment_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN display_color VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE users ADD COLUMN biometric_id_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN dependency_type VARCHAR(20);