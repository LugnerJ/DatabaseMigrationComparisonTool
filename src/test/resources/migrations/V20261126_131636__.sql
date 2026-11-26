DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_account_read;
DROP USER IF EXISTS service_account_write;
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'pending'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    last_login TIMESTAMP
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description VARCHAR(255),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_data (
    project_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES project_categories(category_id),
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_type VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    assigned_user_id INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(200),
    deadline TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    task_status VARCHAR(20)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    created_by VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_account_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON application_users TO service_account_read;
GRANT SELECT ON user_profiles TO service_account_read;
GRANT SELECT ON project_categories TO service_account_read;
GRANT SELECT ON project_data TO service_account_read;
GRANT SELECT ON project_members TO service_account_read;
GRANT SELECT ON project_tasks TO service_account_read;
GRANT SELECT ON system_logs TO service_account_read;
GRANT SELECT, INSERT, UPDATE ON application_users TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON project_categories TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON project_data TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_account_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account_write;
GRANT SELECT, INSERT ON system_logs TO service_account_write;
ALTER TABLE project_data ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_data ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE application_users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE application_users ADD COLUMN auth_method VARCHAR(20);
ALTER TABLE project_data ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_data ADD COLUMN region VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);
INSERT INTO application_users (username, email, account_status) VALUES ('admin_user', 'admin@example.com', 'active');
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Development', 'Software engineering projects', 1);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Marketing', 'Promotion and outreach', 2);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Research', 'Advanced study', 3);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Operations', 'Day to day maintenance', 4);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Legal', 'Regulatory compliance', 5);
INSERT INTO system_logs (log_level, message, created_by) VALUES ('INFO', 'Database migration initiated', 'system');
INSERT INTO system_logs (log_level, message, created_by) VALUES ('INFO', 'Tables created successfully', 'system');
INSERT INTO system_logs (log_level, message, created_by) VALUES ('INFO', 'Users permissions granted', 'system');
INSERT INTO system_logs (log_level, message, created_by) VALUES ('INFO', 'Migration complete', 'system');