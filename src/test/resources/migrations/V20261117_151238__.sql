DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    preferences_notifications BOOLEAN DEFAULT TRUE,
    security_question VARCHAR(255),
    security_answer VARCHAR(255),
    login_attempts INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users_profiles(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT TRUE,
    priority_level INT DEFAULT 1,
    category VARCHAR(100),
    department VARCHAR(100),
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_name VARCHAR(50) DEFAULT 'contributor',
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level INT DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    task_priority VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON users_profiles TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS address_line_1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_report TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS management_notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_status VARCHAR(50);
INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@internal.corp', 'System Administrator');
INSERT INTO projects (project_name, description, budget) VALUES ('Q4 Infrastructure Upgrade', 'Upgrading the core server cluster hardware', 500000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('Client Portal Redesign', 'Improving the user experience of the client dashboard', 150000.00);
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Procure new server units', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Review UI/UX wireframes', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Setup development environment', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Install rack cabling', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Perform load tests', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'User feedback compilation', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Database schema migration', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Power cycle test', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Design system documentation', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Sanity check', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Beta deployment', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Network bandwidth audit', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Client feedback loop', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Log analysis', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Final security patch', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Inventory update', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Final sign off', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Vendor reporting', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Documentation cleanup', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Warranty registration', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Deployment plan', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Heat mapping', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Performance profiling', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Airflow testing', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Accessibility audit', 'medium');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'UPS backup check', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Unit testing suite', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'RMA handling', 'low');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Integration testing', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (1, 'Firmware updates', 'high');
INSERT INTO project_tasks (project_id, task_title, task_priority) VALUES (2, 'Load testing', 'high');