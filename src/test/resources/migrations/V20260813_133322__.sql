DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    message TEXT,
    severity VARCHAR(20),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 40);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT ON projects TO project_manager;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN error_code INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE users ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_logs ADD COLUMN component_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE task_assignments ADD COLUMN status_code INTEGER;
ALTER TABLE users ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_logs ADD COLUMN trace_info TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE tasks ADD COLUMN document_reference VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_logs ADD COLUMN log_level_code INTEGER;
ALTER TABLE users ADD COLUMN language_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_compliance_check BOOLEAN;
ALTER TABLE tasks ADD COLUMN internal_note TEXT;
ALTER TABLE task_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_logs ADD COLUMN uptime_value NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN packet_size INTEGER;
ALTER TABLE users ADD COLUMN signup_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN certification_id INTEGER;
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_logs ADD COLUMN cpu_usage_percent NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN password_reset_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE task_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN memory_usage_kb INTEGER;
ALTER TABLE users ADD COLUMN session_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_logs ADD COLUMN log_origin_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN account_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN capacity_percentage NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN signature_block TEXT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE users ADD COLUMN display_name VARCHAR(100)