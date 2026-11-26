DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(20) DEFAULT 'dark',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_profiles(id),
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'draft'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(10),
    message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT ON system_logs TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (name, description, owner_id, budget) VALUES ('Main Project', 'Development Phase', 1, 10000.50);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Setup', 3, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Schema Design', 3, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Integration', 2, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'UI Components', 1, 60);
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'System initialization started');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Users created successfully');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Tables created successfully');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Permissions granted to app_user');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Initial data inserted');
INSERT INTO system_logs (log_level, message) VALUES ('INFO', 'Migration sequence completed successfully');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task A', 1, 5 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task B', 1, 10 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task C', 2, 15 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task D', 2, 20 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task E', 3, 25 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task F', 3, 30 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task G', 1, 35 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task H', 1, 40 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task I', 2, 45 FROM projects;
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) SELECT 1, 'Extended Task J', 3, 50 FROM projects;
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 1 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 2 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 3 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 4 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 5 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 6 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 7 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 8 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 9 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 10 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 11 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 12 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 13 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 14 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 15 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 16 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 17 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 18 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 19 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 20 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 21 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 22 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 23 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 24 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 25 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 26 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 27 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 28 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 29 complete');
INSERT INTO system_logs (log_level, message) VALUES ('DEBUG', 'Extended tasks batch 30 complete')