DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS application_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(id)
);

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_viewer;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE profiles ADD COLUMN avatar_url TEXT;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users (username, email) VALUES ('alice_dev', 'alice@company.com');
INSERT INTO users (username, email) VALUES ('bob_mark', 'bob@company.com');
INSERT INTO users (username, email) VALUES ('charlie_fin', 'charlie@company.com');
INSERT INTO users (username, email) VALUES ('dave_hr', 'dave@company.com');
INSERT INTO users (username, email) VALUES ('eve_ops', 'eve@company.com');

INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'Alice', 'Engineer');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (2, 'Bob', 'Marketer');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (3, 'Charlie', 'Finance');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (4, 'Dave', 'HumanResources');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (5, 'Eve', 'Operations');

INSERT INTO projects (department_id, name, budget, start_date) VALUES (1, 'Cloud Migration', 50000.00, '2023-01-01');
INSERT INTO projects (department_id, name, budget, start_date) VALUES (2, 'Summer Campaign', 20000.00, '2023-04-01');
INSERT INTO projects (department_id, name, budget, start_date) VALUES (3, 'Budget Audit', 5000.00, '2023-05-01');
INSERT INTO projects (department_id, name, budget, start_date) VALUES (4, 'Hiring Drive', 10000.00, '2023-06-01');
INSERT INTO projects (department_id, name, budget, start_date) VALUES (5, 'Facility Upgrade', 75000.00, '2023-07-01');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup AWS', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deploy VPC', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Social Ads', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Reconcile Q1', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Interview Candidates', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Office Renovation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Migrate DB', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Email Blast', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Audit Report', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Job Postings', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'New Desks', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Copywriting', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Tax Filing', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Onboarding', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Security System', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Testing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Event Planning', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Compliance Check', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Review Resumes', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Network Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Graphic Design', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Ledger Entry', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Screening', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'HVAC Install', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final UAT', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Influencer Outreach', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Closing Books', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Offer Letters', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Signage Update', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Go Live', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Analytics Setup', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Internal Review', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Training Sessions', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Completion Walkthrough', 1);