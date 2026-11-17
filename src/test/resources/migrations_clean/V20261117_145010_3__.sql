DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    internal_code VARCHAR(20)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    address_street VARCHAR(100),
    address_city VARCHAR(50),
    address_zip VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(20, 2),
    established_date DATE
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(50),
    hired_date DATE,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    total_estimated_cost NUMERIC(20, 2)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO users (username, email, internal_code) VALUES ('admin_user', 'admin@example.com', 'SYS-001');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO projects (project_name, total_estimated_cost) VALUES ('Core Migration', 150000.00);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours_to_complete INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE users ADD COLUMN bio_summary TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN contract_type VARCHAR(20);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_dept ON projects(dept_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_staff_dept ON department_staff(dept_id);
CREATE INDEX idx_profiles_user ON user_profiles(user_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_name ON projects(project_name);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);
CREATE INDEX idx_staff_user ON department_staff(user_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_status ON project_tasks(is_completed);
CREATE INDEX idx_dept_budget ON departments(budget);
CREATE INDEX idx_projects_start ON projects(start_date);
CREATE INDEX idx_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_user_internal ON users(internal_code);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN dept_id SET NOT NULL;
ALTER TABLE department_staff ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN assigned_user_id SET NOT NULL;