DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_manager;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'pending',
    phone_number VARCHAR(20),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES users_profiles(id),
    priority_level INT DEFAULT 1,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES users_profiles(id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    progress_percentage INT DEFAULT 0,
    complexity_score INT,
    notes TEXT
);

CREATE ROLE admin_role;
CREATE ROLE analyst_role;
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO admin_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO admin_role;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT, INSERT ON project_tasks TO data_manager;

INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@corp.com', 'Alice', 'Smith', 1);
INSERT INTO users_profiles (username, email, first_name, last_name, department_id) VALUES ('bwayne', 'bwayne@corp.com', 'Bruce', 'Wayne', 2);

INSERT INTO projects (title, description, start_date, end_date, owner_id, budget, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-12-31', 1, 150000.00, 'active');
INSERT INTO projects (title, description, start_date, end_date, owner_id, budget, status) VALUES ('Internal Portal', 'Refactor employee intranet', '2024-03-01', '2024-06-01', 2, 50000.00, 'in_progress');

INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Project Lead', TRUE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (2, 3, 'HR Liaison', TRUE);

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, complexity_score) VALUES (1, 'Database Schema Design', 1, '2024-02-01', 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, complexity_score) VALUES (1, 'API Documentation', 2, '2024-02-15', 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, complexity_score) VALUES (2, 'Draft Requirements', 3, '2024-03-15', 3);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE users_profiles ADD COLUMN internal_rating INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE projects SET category = 'Operations' WHERE id = 2;
UPDATE project_tasks SET priority_label = 'High' WHERE id = 1;
UPDATE project_tasks SET priority_label = 'Medium' WHERE id = 2;
UPDATE project_tasks SET priority_label = 'Low' WHERE id = 3;
UPDATE departments SET region = 'North America' WHERE code = 'ENG';
UPDATE departments SET region = 'Europe' WHERE code = 'HR';
UPDATE departments SET region = 'Asia' WHERE code = 'MKT';

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, complexity_score, priority_label) VALUES (1, 'Security Audit', 1, '2024-05-01', 9, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, complexity_score, priority_label) VALUES (2, 'Stakeholder Meeting', 3, '2024-04-01', 2, 'Low');