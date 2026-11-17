DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON users TO auditor_user;
GRANT SELECT ON profiles TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_members TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 450000.00);

INSERT INTO users (username, email) VALUES ('jdoe', 'jdoe@example.com');
INSERT INTO users (username, email) VALUES ('asmith', 'asmith@example.com');
INSERT INTO users (username, email) VALUES ('bwayne', 'bwayne@example.com');
INSERT INTO users (username, email) VALUES ('ckent', 'ckent@example.com');
INSERT INTO users (username, email) VALUES ('dprince', 'dprince@example.com');

INSERT INTO projects (department_id, title, status) VALUES (1, 'System Migration', 'active');
INSERT INTO projects (department_id, title, status) VALUES (2, 'Brand Refresh', 'planning');
INSERT INTO projects (department_id, title, status) VALUES (3, 'Recruitment Drive', 'active');
INSERT INTO projects (department_id, title, status) VALUES (4, 'Annual Audit', 'planning');
INSERT INTO projects (department_id, title, status) VALUES (5, 'Logistics Optimization', 'active');

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Backup Database', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Configure Servers', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (2, 3, 'Design Logos', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (3, 4, 'Interview Candidates', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (5, 5, 'Supply Chain Analysis', 2);

INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'John', 'Doe');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (2, 'Alice', 'Smith');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (3, 'Bruce', 'Wayne');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (4, 'Clark', 'Kent');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (5, 'Diana', 'Prince');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'Lead');

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER[];
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100)[];