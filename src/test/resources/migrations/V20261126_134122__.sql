DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    department_id INTEGER REFERENCES company_departments(department_id),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE,
    rank_level INTEGER DEFAULT 1,
    access_token VARCHAR(512),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'draft',
    created_by INTEGER REFERENCES user_profiles(user_id),
    metadata_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_rank INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    tags TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO company_departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-001');
INSERT INTO company_departments (name, budget, location, internal_code) VALUES ('Marketing', 250000.00, 'London', 'MKT-002');
INSERT INTO company_departments (name, budget, location, internal_code) VALUES ('Human Resources', 100000.00, 'Berlin', 'HR-003');
INSERT INTO company_departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Paris', 'SLS-004');
INSERT INTO company_departments (name, budget, location, internal_code) VALUES ('Operations', 400000.00, 'Tokyo', 'OPS-005');

INSERT INTO user_profiles (username, email, bio, department_id, is_admin) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 1, TRUE);
INSERT INTO user_profiles (username, email, bio, department_id, is_admin) VALUES ('dev_one', 'dev1@corp.com', 'Senior Developer', 1, FALSE);
INSERT INTO user_profiles (username, email, bio, department_id, is_admin) VALUES ('marketer_one', 'mkt1@corp.com', 'Content Manager', 2, FALSE);

INSERT INTO projects (title, description, budget_allocated, status, created_by) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 50000.00, 'active', 1);
INSERT INTO projects (title, description, budget_allocated, status, created_by) VALUES ('Brand Refresh', 'Update corporate identity', 15000.00, 'planning', 1);

INSERT INTO project_tasks (project_id, assigned_to, title, description, estimated_hours, status) VALUES (1, 2, 'Design Architecture', 'Design the new cloud infrastructure', 40, 'in-progress');
INSERT INTO project_tasks (project_id, assigned_to, title, description, estimated_hours, status) VALUES (1, 2, 'Setup VPC', 'Configure network layers', 20, 'pending');
INSERT INTO project_tasks (project_id, assigned_to, title, description, estimated_hours, status) VALUES (2, 3, 'Draft Logo', 'Create initial sketches for logo', 10, 'pending');

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(100);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Contributor');