DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    head_of_department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20) DEFAULT 'planned',
    total_budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level VARCHAR(20),
    category VARCHAR(50),
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO departments (name, budget_code, head_of_department) VALUES ('Engineering', 'ENG-001', 'Alice Smith');
INSERT INTO departments (name, budget_code, head_of_department) VALUES ('Marketing', 'MKT-002', 'Bob Jones');
INSERT INTO profiles (username, email, first_name, last_name, bio) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 'Senior Developer');
INSERT INTO profiles (username, email, first_name, last_name, bio) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 'Lead Architect');
INSERT INTO projects (department_id, project_name, description, start_date, end_date, priority, total_budget) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', '2023-12-31', 1, 500000.00);
INSERT INTO projects (department_id, project_name, description, start_date, end_date, priority, total_budget) VALUES (2, 'Q3 Campaign', 'Global branding campaign', '2023-07-01', '2023-09-30', 2, 150000.00);
INSERT INTO project_members (project_id, profile_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, profile_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, priority_level) VALUES (1, 1, 'Setup VPC', 'Configure private and public subnets', '2023-02-01', 40, 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, priority_level) VALUES (1, 2, 'Define IAM', 'Set up policies and roles', '2023-02-15', 20, 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, priority_level) VALUES (2, 1, 'Design Ads', 'Create social media assets', '2023-07-15', 80, 'High');
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_area VARCHAR(50);
ALTER TABLE project_members ADD COLUMN weekly_capacity NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;