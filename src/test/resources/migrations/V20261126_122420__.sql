DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    dept_id INT REFERENCES departments(id),
    role_type VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INT REFERENCES user_profiles(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    description TEXT,
    allocated_hours INT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES user_profiles(id),
    task_title VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    severity VARCHAR(50),
    estimated_points INT,
    completed_at TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON user_profiles TO staff_role;
GRANT SELECT, UPDATE ON projects TO staff_role;
GRANT SELECT ON project_members TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO user_profiles (username, email, full_name, role_type) VALUES ('alice_dev', 'alice@company.com', 'Alice Developer', 'Senior');
INSERT INTO user_profiles (username, email, full_name, role_type) VALUES ('bob_mark', 'bob@company.com', 'Bob Marketer', 'Junior');
INSERT INTO user_profiles (username, email, full_name, role_type) VALUES ('charlie_hr', 'charlie@company.com', 'Charlie HR', 'Manager');
INSERT INTO user_profiles (username, email, full_name, role_type) VALUES ('diana_sales', 'diana@company.com', 'Diana Sales', 'Mid');
INSERT INTO user_profiles (username, email, full_name, role_type) VALUES ('evan_ops', 'evan@company.com', 'Evan Operations', 'Lead');

INSERT INTO projects (project_name, owner_id, status, priority) VALUES ('Cloud Migration', 1, 'In Progress', 1);
INSERT INTO projects (project_name, owner_id, status, priority) VALUES ('Brand Refresh', 2, 'Planning', 2);
INSERT INTO projects (project_name, owner_id, status, priority) VALUES ('Internal Audit', 3, 'Pending', 3);
INSERT INTO projects (project_name, owner_id, status, priority) VALUES ('Q4 Sales Drive', 4, 'Active', 1);
INSERT INTO projects (project_name, owner_id, status, priority) VALUES ('Data Center Maintenance', 5, 'Active', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_title, status, severity) VALUES (1, 1, 'Refactor Auth', 'Open', 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, severity) VALUES (2, 2, 'Social Media Campaign', 'In Progress', 'Medium');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, severity) VALUES (3, 3, 'Review Policy Docs', 'Open', 'Low');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, severity) VALUES (4, 4, 'Prepare Reports', 'Done', 'High');
INSERT INTO project_tasks (project_id, assigned_to, task_title, status, severity) VALUES (5, 5, 'Server Patching', 'In Progress', 'Critical');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_number INT;

ALTER TABLE user_profiles ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN manager_id INT;
ALTER TABLE user_profiles ADD COLUMN hire_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address_line1 TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN deadline_extension BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN qa_owner INT;
ALTER TABLE project_tasks ADD COLUMN time_spent INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN is_blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;