DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_account;
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_office VARCHAR(100),
    description TEXT
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    age INTEGER,
    joined_date DATE,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    preferences_theme VARCHAR(20),
    notification_email BOOLEAN DEFAULT TRUE,
    notification_sms BOOLEAN DEFAULT FALSE,
    profile_url VARCHAR(500),
    is_deleted BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_public BOOLEAN DEFAULT TRUE,
    category VARCHAR(100),
    tags TEXT[],
    visibility_level VARCHAR(20),
    parent_project_id INTEGER,
    budget_allocated NUMERIC(15, 2),
    completion_percentage INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    priority VARCHAR(20),
    difficulty_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    time_spent INTEGER,
    is_billable BOOLEAN DEFAULT TRUE,
    attachment_path VARCHAR(500),
    version_id INTEGER,
    created_by INTEGER,
    modified_by INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_account;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS headcount INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS social_security_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(255);
INSERT INTO departments (name, code, manager_name, budget, location_office) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00, 'Building A');
INSERT INTO departments (name, code, manager_name, budget, location_office) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00, 'Building B');
INSERT INTO users_profiles (username, email, department_id, first_name, last_name, age) VALUES ('jdoe', 'john@example.com', 1, 'John', 'Doe', 30);
INSERT INTO users_profiles (username, email, department_id, first_name, last_name, age) VALUES ('asmith', 'alice@example.com', 1, 'Alice', 'Smith', 35);
INSERT INTO projects (owner_id, title, status, priority, budget_allocated) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 1, 100000.00);
INSERT INTO project_members (project_id, user_id, role, hourly_rate) VALUES (1, 1, 'Lead', 150.00);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority) VALUES (1, 1, 'Refactor Database', 'OPEN', 'HIGH');
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, priority) VALUES (1, 1, 'Write Documentation', 'PENDING', 'MEDIUM');
UPDATE users_profiles SET is_verified = TRUE WHERE username = 'jdoe';
UPDATE projects SET completion_percentage = 25 WHERE title = 'Cloud Migration';
UPDATE departments SET headcount = 45 WHERE code = 'ENG';
UPDATE departments SET headcount = 12 WHERE code = 'MKT';
UPDATE project_members SET permissions_level = 5 WHERE role = 'Lead';
UPDATE project_tasks SET difficulty_score = 8 WHERE task_name = 'Refactor Database';
UPDATE project_tasks SET time_spent = 12 WHERE task_name = 'Write Documentation';
INSERT INTO departments (name, code, manager_name, budget) VALUES ('HR', 'HRD', 'Charlie Brown', 100000.00);
INSERT INTO users_profiles (username, email, department_id, first_name, last_name) VALUES ('cwhite', 'charlie@example.com', 3, 'Charlie', 'White');
INSERT INTO projects (owner_id, title, status, priority) VALUES (2, 'Employee Onboarding', 'PLANNED', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Setup Payroll', 'PLANNED');
COMMIT;