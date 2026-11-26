DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(255),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Primary Administrator');
INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Database Migration Project', 50000.00, 'in-progress');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('users', 'INSERT', 'system', 'Created initial admin user');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Initialized main project');

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN birth_date DATE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE projects SET category = 'Engineering' WHERE title = 'Database Migration Project';
UPDATE user_profiles SET birth_date = '1990-01-01' WHERE user_id = 1;
UPDATE project_members SET hours_allocated = 40 WHERE project_id = 1;
UPDATE audit_logs SET severity_level = 'LOW' WHERE action_type = 'INSERT';

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(log_timestamp);
CREATE INDEX idx_user_profiles_city ON user_profiles(city);
CREATE INDEX idx_project_members_user ON project_members(user_id);

ALTER TABLE users ALTER COLUMN username SET STATISTICS 1000;
ALTER TABLE projects ALTER COLUMN status SET STATISTICS 500;
ALTER TABLE audit_logs ALTER COLUMN action_type SET STATISTICS 200;
ALTER TABLE user_profiles ALTER COLUMN zip_code SET STATISTICS 100;
ALTER TABLE project_members ALTER COLUMN role SET STATISTICS 100;

COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON TABLE projects IS 'Stores project metadata and status';
COMMENT ON TABLE audit_logs IS 'System wide event tracking';
COMMENT ON TABLE user_profiles IS 'Detailed demographic info for users';
COMMENT ON TABLE project_members IS 'Linking table for users and projects';

COMMIT;