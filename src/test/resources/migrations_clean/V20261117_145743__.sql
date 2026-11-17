DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON users TO read_only_user;
GRANT SELECT ON user_profiles TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_members TO read_only_user;
GRANT SELECT ON project_tasks TO read_only_user;
GRANT SELECT ON task_comments TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;

ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, code, budget_limit, region) VALUES ('Engineering', 'ENG', 500000.00, 'North America');
INSERT INTO departments (name, code, budget_limit, region) VALUES ('Human Resources', 'HR', 100000.00, 'Europe');
INSERT INTO departments (name, code, budget_limit, region) VALUES ('Marketing', 'MKT', 250000.00, 'Asia');
INSERT INTO departments (name, code, budget_limit, region) VALUES ('Sales', 'SAL', 300000.00, 'South America');
INSERT INTO departments (name, code, budget_limit, region) VALUES ('Finance', 'FIN', 200000.00, 'Africa');

INSERT INTO users (username, email, department_id, is_verified) VALUES ('admin', 'admin@corp.com', 1, TRUE);
INSERT INTO users (username, email, department_id, is_verified) VALUES ('jdoe', 'jdoe@corp.com', 1, TRUE);
INSERT INTO users (username, email, department_id, is_verified) VALUES ('asmith', 'asmith@corp.com', 2, TRUE);
INSERT INTO users (username, email, department_id, is_verified) VALUES ('bwayne', 'bwayne@corp.com', 3, TRUE);
INSERT INTO users (username, email, department_id, is_verified) VALUES ('ckent', 'ckent@corp.com', 4, TRUE);

INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Apollo', 'Moon landing initiative', 1000000.00, 'active', 1);
INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Hermes', 'Courier system overhaul', 50000.00, 'planned', 2);
INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Zeus', 'Cloud infrastructure', 750000.00, 'active', 3);
INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Hera', 'Internal HR portal', 25000.00, 'pending', 4);
INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Poseidon', 'Maritime data analytics', 150000.00, 'planned', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 1, 'Define core modules', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'Build database schema', 1, 80);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (2, 3, 'Requirement gathering', 2, 20);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (3, 4, 'Setup server environment', 1, 60);
INSERT INTO project_tasks (project_id, assigned_to, title, priority, estimated_hours) VALUES (4, 5, 'UI/UX Design', 3, 100);

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    user_info VARCHAR(255)
);

ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN status_code INTEGER;
ALTER TABLE audit_log ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_log ADD COLUMN execution_time_ms INTEGER;

GRANT SELECT ON audit_log TO read_only_user;
GRANT SELECT, INSERT ON audit_log TO service_app;