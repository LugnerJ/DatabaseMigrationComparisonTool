DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role_type VARCHAR(50),
    employment_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(id),
    priority_level INTEGER,
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50),
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    assignment_code VARCHAR(50) UNIQUE,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    allocation_percentage INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON users TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON tasks TO manager_user;
GRANT ALL PRIVILEGES ON task_comments TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building B');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building C');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (name, code, office_location) VALUES ('Operations', 'OPS', 'Building E');

INSERT INTO users (username, email, password_hash, department_id, role_type) VALUES ('alice', 'alice@company.com', 'hash1', 1, 'admin');
INSERT INTO users (username, email, password_hash, department_id, role_type) VALUES ('bob', 'bob@company.com', 'hash2', 1, 'dev');
INSERT INTO users (username, email, password_hash, department_id, role_type) VALUES ('charlie', 'charlie@company.com', 'hash3', 2, 'manager');
INSERT INTO users (username, email, password_hash, department_id, role_type) VALUES ('david', 'david@company.com', 'hash4', 3, 'recruiter');
INSERT INTO users (username, email, password_hash, department_id, role_type) VALUES ('eve', 'eve@company.com', 'hash5', 4, 'analyst');

INSERT INTO projects (title, description, status, owner_id, priority_level) VALUES ('System Migration', 'DB Upgrade', 'In Progress', 1, 1);
INSERT INTO projects (title, description, status, owner_id, priority_level) VALUES ('Q3 Marketing', 'Social campaign', 'Pending', 3, 2);
INSERT INTO projects (title, description, status, owner_id, priority_level) VALUES ('Hiring Drive', 'Recruitment push', 'Active', 4, 3);
INSERT INTO projects (title, description, status, owner_id, priority_level) VALUES ('Budget Audit', 'Fiscal review', 'Not Started', 5, 1);
INSERT INTO projects (title, description, status, owner_id, priority_level) VALUES ('Security Patch', 'Vulnerability fix', 'In Progress', 1, 1);

INSERT INTO tasks (project_id, title, status, complexity_score) VALUES (1, 'Schema Design', 'Completed', 5);
INSERT INTO tasks (project_id, title, status, complexity_score) VALUES (1, 'Data Migration', 'In Progress', 8);
INSERT INTO tasks (project_id, title, status, complexity_score) VALUES (2, 'Ad Copy', 'Pending', 3);
INSERT INTO tasks (project_id, title, status, complexity_score) VALUES (3, 'Job Posting', 'Done', 2);
INSERT INTO tasks (project_id, title, status, complexity_score) VALUES (5, 'Firewall Rules', 'In Progress', 7);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial schema looks good');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Migration is 50 percent complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 1, 'Prioritizing this');

ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_floor INTEGER;
ALTER TABLE users ADD COLUMN building_code VARCHAR(10);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE tasks ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_automation BOOLEAN DEFAULT FALSE