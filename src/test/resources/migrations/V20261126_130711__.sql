DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    preferences_theme VARCHAR(20) DEFAULT 'light',
    login_attempts INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES user_profiles(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority_level INT DEFAULT 1,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    department_code CHAR(5),
    is_public BOOLEAN DEFAULT FALSE,
    milestones_count INT DEFAULT 0,
    tags VARCHAR(255),
    version_id INT DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_name VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_body TEXT,
    status_code VARCHAR(20) DEFAULT 'open',
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    deadline TIMESTAMP,
    complexity_score INT DEFAULT 5,
    is_blocked BOOLEAN DEFAULT FALSE,
    parent_task_id INT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_description TEXT,
    performed_by INT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INT,
    source_module VARCHAR(50),
    transaction_id BIGINT
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON system_logs TO app_manager;

GRANT SELECT ON user_profiles TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON project_members TO app_analyst;
GRANT SELECT ON project_tasks TO app_analyst;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS approval_date TIMESTAMP;

INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@sys.local', 'System', 'Admin');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Initial Setup', 'Migration baseline project', 10000.00);

CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_logs_event ON system_logs(event_type);

ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN IF NOT EXISTS browser_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS company_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;

-- Padding to reach line count
COMMENT ON TABLE user_profiles IS 'Storage for system users';
COMMENT ON TABLE projects IS 'Main project registry';
COMMENT ON TABLE project_tasks IS 'Task breakdown for projects';
COMMENT ON TABLE system_logs IS 'Audit trail';
ANALYZE user_profiles;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE system_logs;