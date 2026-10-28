DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_app_user;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    department_id INTEGER REFERENCES company_departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50),
    deadline DATE
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app_user;

ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN annual_review_month INTEGER;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN verification_token VARCHAR(255);

ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN complexity_factor INTEGER;

INSERT INTO company_departments (department_name, budget, manager_name) VALUES ('Engineering', 500000.00, 'Alice');
INSERT INTO company_departments (department_name, budget, manager_name) VALUES ('Marketing', 200000.00, 'Bob');
INSERT INTO company_departments (department_name, budget, manager_name) VALUES ('Human Resources', 100000.00, 'Charlie');
INSERT INTO company_departments (department_name, budget, manager_name) VALUES ('Sales', 300000.00, 'David');
INSERT INTO company_departments (department_name, budget, manager_name) VALUES ('Support', 150000.00, 'Eve');

INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.local', 1);
INSERT INTO users (username, email, department_id) VALUES ('jdoe', 'jdoe@corp.local', 1);
INSERT INTO users (username, email, department_id) VALUES ('asmith', 'asmith@corp.local', 2);
INSERT INTO users (username, email, department_id) VALUES ('bwayne', 'bwayne@corp.local', 3);
INSERT INTO users (username, email, department_id) VALUES ('ckent', 'ckent@corp.local', 4);

INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Alpha', 1, 1);
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Beta', 2, 2);
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Gamma', 3, 3);
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Delta', 1, 4);
INSERT INTO projects (project_name, priority_level, owner_id) VALUES ('Epsilon', 5, 5);

INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Initialize Database', 10);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Design Schema', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'Setup Frontend', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (3, 'Write Docs', 5);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (4, 'Client Meeting', 2);

ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_ready BOOLEAN DEFAULT TRUE;

ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);

ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN location_state VARCHAR(50);