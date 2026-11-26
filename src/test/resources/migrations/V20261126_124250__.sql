DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    job_title VARCHAR(150),
    phone_number VARCHAR(20)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_of_department VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    location_city VARCHAR(100),
    internal_code VARCHAR(10) UNIQUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INT REFERENCES company_departments(dept_id),
    status VARCHAR(50),
    priority_level INT,
    description TEXT,
    estimated_hours INT,
    manager_id INT REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    hourly_rate DECIMAL(10, 2),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50),
    estimated_effort_hours INT,
    actual_effort_hours INT,
    difficulty_rating INT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON project_members TO developer_role;

ALTER TABLE user_profiles ADD COLUMN internal_rank INT;
ALTER TABLE user_profiles ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);

INSERT INTO company_departments (dept_name, head_of_department, budget_allocation, location_city, internal_code) 
VALUES ('Engineering', 'Alice Smith', 5000000.00, 'New York', 'ENG01');
INSERT INTO company_departments (dept_name, head_of_department, budget_allocation, location_city, internal_code) 
VALUES ('Marketing', 'Bob Jones', 2000000.00, 'San Francisco', 'MKT01');
INSERT INTO company_departments (dept_name, head_of_department, budget_allocation, location_city, internal_code) 
VALUES ('Operations', 'Charlie Brown', 3500000.00, 'Austin', 'OPS01');
INSERT INTO company_departments (dept_name, head_of_department, budget_allocation, location_city, internal_code) 
VALUES ('Finance', 'Diana Prince', 1000000.00, 'Chicago', 'FIN01');
INSERT INTO company_departments (dept_name, head_of_department, budget_allocation, location_city, internal_code) 
VALUES ('Legal', 'Edward Norton', 800000.00, 'Boston', 'LEG01');

INSERT INTO user_profiles (username, email, job_title, internal_rank, access_level) 
VALUES ('jdoe', 'jdoe@example.com', 'Senior Engineer', 5, 'admin');
INSERT INTO user_profiles (username, email, job_title, internal_rank, access_level) 
VALUES ('asmith', 'asmith@example.com', 'Manager', 8, 'admin');
INSERT INTO user_profiles (username, email, job_title, internal_rank, access_level) 
VALUES ('bwayne', 'bwayne@example.com', 'Developer', 3, 'user');

INSERT INTO projects (project_name, start_date, dept_id, status, priority_level) 
VALUES ('Infrastructure Upgrade', '2023-01-01', 1, 'Active', 1);
INSERT INTO projects (project_name, start_date, dept_id, status, priority_level) 
VALUES ('Q4 Marketing Campaign', '2023-10-01', 2, 'Planning', 2);

INSERT INTO project_tasks (project_id, task_title, status, priority_label, is_billable) 
VALUES (1, 'Database Migration', 'In Progress', 'High', TRUE);
INSERT INTO project_tasks (project_id, task_title, status, priority_label, is_billable) 
VALUES (1, 'Server Optimization', 'Backlog', 'Medium', TRUE);
INSERT INTO project_tasks (project_id, task_title, status, priority_label, is_billable) 
VALUES (2, 'Social Media Ads', 'Backlog', 'Low', FALSE);

CREATE INDEX idx_user_username ON user_profiles(username);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department_id INT;
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_members ADD COLUMN security_clearance INT;
ALTER TABLE project_members ADD COLUMN vacation_days_accrued INT;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_group_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN internal_log_id VARCHAR(50);