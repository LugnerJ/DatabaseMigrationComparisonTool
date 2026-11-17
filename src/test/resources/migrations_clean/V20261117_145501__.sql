DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_type VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(50)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN security_level INTEGER;
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);

INSERT INTO company_departments (dept_name, budget, location, established_date, head_of_department, fiscal_year) VALUES ('Engineering', 500000.00, 'New York', '2020-01-01', 'Alice Smith', 2024);
INSERT INTO company_departments (dept_name, budget, location, established_date, head_of_department, fiscal_year) VALUES ('Marketing', 250000.00, 'London', '2021-05-15', 'Bob Jones', 2024);
INSERT INTO company_departments (dept_name, budget, location, established_date, head_of_department, fiscal_year) VALUES ('HR', 150000.00, 'Berlin', '2019-11-20', 'Charlie Brown', 2024);
INSERT INTO company_departments (dept_name, budget, location, established_date, head_of_department, fiscal_year) VALUES ('Sales', 300000.00, 'Paris', '2022-02-10', 'Diana Prince', 2024);
INSERT INTO company_departments (dept_name, budget, location, established_date, head_of_department, fiscal_year) VALUES ('Product', 400000.00, 'Tokyo', '2023-08-30', 'Edward Norton', 2024);

INSERT INTO user_profiles (username, email, bio, internal_code, security_level) VALUES ('dev1', 'dev1@company.com', 'Backend Developer', 'D-001', 1);
INSERT INTO user_profiles (username, email, bio, internal_code, security_level) VALUES ('dev2', 'dev2@company.com', 'Frontend Developer', 'D-002', 1);
INSERT INTO user_profiles (username, email, bio, internal_code, security_level) VALUES ('mgr1', 'mgr1@company.com', 'Project Manager', 'M-001', 2);
INSERT INTO user_profiles (username, email, bio, internal_code, security_level) VALUES ('mgr2', 'mgr2@company.com', 'Department Head', 'M-002', 3);
INSERT INTO user_profiles (username, email, bio, internal_code, security_level) VALUES ('admin1', 'admin@company.com', 'System Admin', 'A-001', 5);

INSERT INTO projects (name, dept_id, start_date, status, description, priority, project_lead, funding_source) VALUES ('Migration Alpha', 1, '2024-01-01', 'Active', 'Moving to Cloud', 1, 'Alice Smith', 'Internal');
INSERT INTO projects (name, dept_id, start_date, status, description, priority, project_lead, funding_source) VALUES ('Marketing Reach', 2, '2024-02-01', 'Planning', 'SEO Optimization', 2, 'Bob Jones', 'Budget');
INSERT INTO projects (name, dept_id, start_date, status, description, priority, project_lead, funding_source) VALUES ('Hiring Sprint', 3, '2024-03-01', 'Active', 'Recruit 50 people', 3, 'Charlie Brown', 'General');
INSERT INTO projects (name, dept_id, start_date, status, description, priority, project_lead, funding_source) VALUES ('Q1 Sales', 4, '2024-01-01', 'Complete', 'Sales drive', 1, 'Diana Prince', 'Commission');
INSERT INTO projects (name, dept_id, start_date, status, description, priority, project_lead, funding_source) VALUES ('Product Refactor', 5, '2024-04-01', 'Active', 'Refactoring API', 1, 'Edward Norton', 'R&D');

INSERT INTO project_tasks (project_id, assignee_id, title, description, deadline, is_completed, estimated_hours, actual_hours, category, priority_score, risk_level) VALUES (1, 1, 'Database Schema', 'Define tables', '2024-05-01', FALSE, 20, 5, 'Backend', 10, 'Low');
INSERT INTO project_tasks (project_id, assignee_id, title, description, deadline, is_completed, estimated_hours, actual_hours, category, priority_score, risk_level) VALUES (1, 2, 'API Endpoint', 'Create routes', '2024-06-01', FALSE, 40, 0, 'Backend', 8, 'Medium');
INSERT INTO project_tasks (project_id, assignee_id, title, description, deadline, is_completed, estimated_hours, actual_hours, category, priority_score, risk_level) VALUES (2, 3, 'Ad Campaign', 'Set up Ads', '2024-07-01', FALSE, 10, 0, 'Marketing', 5, 'Low');
INSERT INTO project_tasks (project_id, assignee_id, title, description, deadline, is_completed, estimated_hours, actual_hours, category, priority_score, risk_level) VALUES (3, 4, 'Job Posts', 'Post to LinkedIn', '2024-08-01', FALSE, 5, 0, 'HR', 3, 'Low');
INSERT INTO project_tasks (project_id, assignee_id, title, description, deadline, is_completed, estimated_hours, actual_hours, category, priority_score, risk_level) VALUES (5, 5, 'Refactor Auth', 'Security patch', '2024-09-01', FALSE, 50, 10, 'Security', 10, 'High');