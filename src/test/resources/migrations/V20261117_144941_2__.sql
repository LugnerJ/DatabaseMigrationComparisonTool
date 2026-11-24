DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20) DEFAULT 'medium'
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;

GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE users_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_id_seq TO app_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN salary INTEGER;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(200);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;

INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Development team');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Marketing team');

INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 1, 'Admin', 'Root');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('dev_user', 'dev@corp.com', 1, 'Dev', 'User');

INSERT INTO projects (title, owner_id, department_id, status) VALUES ('Cloud Migration', 1, 1, 'in_progress');
INSERT INTO projects (title, owner_id, department_id, status) VALUES ('Brand Refresh', 2, 2, 'planning');

INSERT INTO project_tasks (project_id, title, assigned_to, severity) VALUES (1, 'Refactor Database', 2, 'high');
INSERT INTO project_tasks (project_id, title, assigned_to, severity) VALUES (1, 'Update Security Docs', 1, 'low');

ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN comments TEXT;
ALTER TABLE users ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE users ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;