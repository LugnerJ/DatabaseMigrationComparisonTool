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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON projects TO staff_role;
GRANT SELECT ON project_tasks TO staff_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 200000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('alice_dev', 'alice@company.com', 1, 'Senior Backend Developer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('bob_hr', 'bob@company.com', 2, 'HR Manager');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('charlie_mkt', 'charlie@company.com', 3, 'Marketing Specialist');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('david_fin', 'david@company.com', 4, 'Financial Analyst');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('eve_ops', 'eve@company.com', 5, 'Operations Lead');

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Recruitment Drive', 'Hire new staff', '2023-06-01', '2023-09-01', 2, 'Planning');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Brand Awareness', 'Social media campaign', '2023-03-01', '2023-06-01', 3, 'Completed');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Audit 2023', 'Annual financial audit', '2023-07-01', '2023-10-01', 4, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Logistics Review', 'Review supply chain', '2023-02-01', '2023-05-01', 5, 'Completed');

INSERT INTO project_tasks (project_id, title, priority, completed, deadline, estimated_hours) VALUES (1, 'Architectural Review', 1, FALSE, '2023-08-01', 40);
INSERT INTO project_tasks (project_id, title, priority, completed, deadline, estimated_hours) VALUES (1, 'Database Setup', 1, FALSE, '2023-09-01', 80);
INSERT INTO project_tasks (project_id, title, priority, completed, deadline, estimated_hours) VALUES (2, 'Job Posting', 2, TRUE, '2023-06-15', 5);
INSERT INTO project_tasks (project_id, title, priority, completed, deadline, estimated_hours) VALUES (3, 'Campaign Creative', 3, TRUE, '2023-04-01', 20);
INSERT INTO project_tasks (project_id, title, priority, completed, deadline, estimated_hours) VALUES (4, 'Compile Reports', 1, FALSE, '2023-08-15', 100);

ALTER TABLE user_profiles ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN role_name SET DATA TYPE VARCHAR(150);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN entry_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN primary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN resource_allocation_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_website_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;