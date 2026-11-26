DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_count INTEGER DEFAULT 0,
    office_location VARCHAR(200)
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(id),
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    employee_level INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES user_profiles(id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO organizations (name, industry, established_date) VALUES ('Global Tech Solutions', 'Technology', '2010-01-01');
INSERT INTO departments (org_id, department_name, budget, office_location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (org_id, department_name, budget, office_location) VALUES (1, 'Human Resources', 150000.00, 'Building B');
INSERT INTO user_profiles (dept_id, username, email, first_name, last_name) VALUES (1, 'john_doe', 'john@example.com', 'John', 'Doe');
INSERT INTO user_profiles (dept_id, username, email, first_name, last_name) VALUES (2, 'jane_smith', 'jane@example.com', 'Jane', 'Smith');
INSERT INTO projects (manager_id, project_name, status, priority_level) VALUES (1, 'Cloud Migration', 'In Progress', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, estimated_hours) VALUES (1, 1, 'Setup Cluster', '2024-12-31 23:59:59', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, due_date, estimated_hours) VALUES (1, 2, 'Design Architecture', '2024-11-15 12:00:00', 20);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Support Consultant');

ALTER TABLE organizations ADD COLUMN region VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN verification_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE organizations ADD COLUMN founded_by VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_index INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN certification_status VARCHAR(50);