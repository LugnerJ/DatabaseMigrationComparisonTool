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
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_type VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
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
GRANT SELECT, UPDATE ON project_tasks TO staff_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Core software development team');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Campaign and outreach team');
INSERT INTO departments (name, code, description) VALUES ('Human Resources', 'HR', 'Staffing and operations');

INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('alice_dev', 'alice@company.com', 'Alice', 'Engineer', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('bob_mark', 'bob@company.com', 'Bob', 'Marketer', 2);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('charlie_hr', 'charlie@company.com', 'Charlie', 'Manager', 3);

INSERT INTO projects (title, budget, start_date, end_date, status, manager_id) VALUES ('System Migration', 50000.00, '2023-01-01', '2023-12-31', 'IN_PROGRESS', 1);
INSERT INTO projects (title, budget, start_date, end_date, status, manager_id) VALUES ('Brand Launch', 25000.00, '2024-02-01', '2024-06-01', 'PLANNING', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, details) VALUES (1, 1, 'Database Schema Setup', 1, '2023-02-01', 'Define primary and foreign keys');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, details) VALUES (1, 1, 'Data Migration Script', 2, '2023-03-01', 'Extract and load historical data');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, due_date, details) VALUES (2, 2, 'Design Logo', 1, '2024-03-01', 'Creative assets development');

ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE departments ADD COLUMN budget_center_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN project_role_desc TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN temp_access_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN entry_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address_line_1 TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN address_line_2 TEXT;
ALTER TABLE projects ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_org VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN log_entry_count INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN hr_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN flagged_for_review BOOLEAN;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2)