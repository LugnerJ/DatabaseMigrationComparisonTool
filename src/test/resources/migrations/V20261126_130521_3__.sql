DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    details TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users_profiles (username, full_name, dept_id, role) VALUES ('jdoe', 'John Doe', 1, 'admin');
INSERT INTO users_profiles (username, full_name, dept_id, role) VALUES ('asmith', 'Alice Smith', 2, 'analyst');
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Alpha', 'Core infrastructure', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Database Design', 2, 80);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API Implementation', 3, 120);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security Review', 1, 20);
INSERT INTO system_logs (event_type, details) VALUES ('INIT', 'System initialization started');
INSERT INTO system_logs (event_type, details) VALUES ('INFO', 'Tables created successfully');
ALTER TABLE users_profiles ADD COLUMN email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES users_profiles(user_id);
INSERT INTO system_logs (event_type, details) VALUES ('SCHEMA_UPDATE', 'Added contact columns to users_profiles');
INSERT INTO system_logs (event_type, details) VALUES ('SCHEMA_UPDATE', 'Added priority and tags to projects');
INSERT INTO system_logs (event_type, details) VALUES ('SCHEMA_UPDATE', 'Added performance metrics to project_tasks');
INSERT INTO system_logs (event_type, details) VALUES ('SCHEMA_UPDATE', 'Added organizational metadata to departments');
CREATE INDEX idx_user_dept ON users_profiles(dept_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_logs_event ON system_logs(event_type);
INSERT INTO system_logs (event_type, details) VALUES ('INDEX_CREATION', 'Indexes applied for performance');
INSERT INTO system_logs (event_type, details) VALUES ('MIGRATION_COMPLETE', 'Database schema migration finished successfully');