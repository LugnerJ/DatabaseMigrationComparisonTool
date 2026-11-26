DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    hired_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    phone_number VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50),
    priority_rank INTEGER,
    estimated_cost NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    hours_allocated NUMERIC(10, 2)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;

GRANT SELECT ON TABLE company_departments TO analyst_user;
GRANT SELECT ON TABLE user_profiles TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_members TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

INSERT INTO company_departments (dept_id, dept_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (dept_id, dept_name, office_location, budget_limit) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO company_departments (dept_id, dept_name, office_location, budget_limit) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO user_profiles (user_id, username, email, dept_id, hired_date) VALUES (101, 'jsmith', 'jsmith@example.com', 1, '2022-01-15');
INSERT INTO user_profiles (user_id, username, email, dept_id, hired_date) VALUES (102, 'dlee', 'dlee@example.com', 2, '2023-03-22');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_rank, estimated_cost) VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 101, 'In-Progress', 1, 150000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_rank, estimated_cost) VALUES (5002, 'Brand Overhaul', '2024-06-01', '2024-09-01', 102, 'Planned', 2, 75000.00);

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, hours_allocated) VALUES (9001, 5001, 'Setup Kubernetes Cluster', 101, '2024-03-01', 8, 40.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, hours_allocated) VALUES (9002, 5001, 'Database Schema Refactor', 101, '2024-04-15', 9, 80.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, complexity_score, hours_allocated) VALUES (9003, 5002, 'Design New Logo', 102, '2024-07-01', 5, 20.00);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE user_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN project_role_description TEXT;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE company_departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE company_departments ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN access_key VARCHAR(100);