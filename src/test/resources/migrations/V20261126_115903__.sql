DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS service_account;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_number INTEGER,
    description TEXT,
    internal_ref_id UUID
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    date_of_birth DATE,
    hire_date DATE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    is_admin BOOLEAN DEFAULT FALSE,
    failed_login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    bio TEXT,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    confidential BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    git_repository VARCHAR(500),
    documentation_url VARCHAR(500),
    risk_level VARCHAR(20),
    notes TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    contract_type VARCHAR(50),
    availability_percentage INTEGER,
    remote_access BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER,
    comments TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    effort_estimate INTEGER,
    actual_effort INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    created_by INTEGER,
    updated_by INTEGER,
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    task_type VARCHAR(50),
    labels TEXT[],
    milestone VARCHAR(100)
);

CREATE ROLE service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_account;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_account;
GRANT SELECT, INSERT, UPDATE ON projects TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_account;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_account;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 150000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SLS', 'Building D', 300000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Finance', 'FIN', 'Building E', 200000.00);

INSERT INTO users_profiles (username, email, first_name, last_name, dept_id, job_title) VALUES ('jsmith', 'jsmith@corp.com', 'John', 'Smith', 1, 'Software Engineer');
INSERT INTO users_profiles (username, email, first_name, last_name, dept_id, job_title) VALUES ('ajones', 'ajones@corp.com', 'Alice', 'Jones', 1, 'DevOps Lead');
INSERT INTO users_profiles (username, email, first_name, last_name, dept_id, job_title) VALUES ('bwilson', 'bwilson@corp.com', 'Bob', 'Wilson', 3, 'Marketing Manager');

INSERT INTO projects (project_name, start_date, owner_id, status, priority) VALUES ('Alpha System', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, owner_id, status, priority) VALUES ('Beta Portal', '2023-06-01', 2, 'Planning', 2);

INSERT INTO project_members (project_id, user_id, role, permission_level) VALUES (1, 1, 'Lead Developer', 5);
INSERT INTO project_members (project_id, user_id, role, permission_level) VALUES (1, 2, 'DevOps', 4);
INSERT INTO project_members (project_id, user_id, role, permission_level) VALUES (2, 2, 'Lead Developer', 5);

INSERT INTO project_tasks (project_id, assigned_to, task_name, status, effort_estimate) VALUES (1, 1, 'Setup Database', 'Completed', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, effort_estimate) VALUES (1, 2, 'Configure CI/CD', 'In Progress', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, effort_estimate) VALUES (2, 2, 'UI Prototyping', 'Pending', 40);

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_user VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS login_attempt_history TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS last_activity TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users_profiles ALTER COLUMN account_status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN confidential SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN remote_access SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_blocked SET DEFAULT FALSE;