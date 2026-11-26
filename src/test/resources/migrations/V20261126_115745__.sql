DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS company_departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    manager_name VARCHAR(100),
    hq_code VARCHAR(10)
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    join_date DATE DEFAULT CURRENT_DATE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    bio TEXT,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    owner_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 0,
    status VARCHAR(50),
    estimated_hours INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_type VARCHAR(50),
    severity_level VARCHAR(20),
    review_date TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON company_departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO company_departments (department_name, budget_allocation, office_location, manager_name, hq_code) 
VALUES ('Research', 500000.00, 'Berlin', 'Dr. Schmidt', 'DE-01');

INSERT INTO company_departments (department_name, budget_allocation, office_location, manager_name, hq_code) 
VALUES ('Engineering', 750000.00, 'Munich', 'Ingrid Tech', 'DE-02');

INSERT INTO users_profiles (username, email, department_id, bio) 
VALUES ('jdoe', 'john.doe@example.com', 1, 'Senior Researcher');

INSERT INTO users_profiles (username, email, department_id, bio) 
VALUES ('asmith', 'alice.smith@example.com', 2, 'Lead Engineer');

INSERT INTO projects (project_name, department_id, owner_id, start_date, status, estimated_hours) 
VALUES ('Database Migration', 2, 2, '2023-10-01', 'In Progress', 120);

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_score, severity_level) 
VALUES (1, 1, 'Write migration scripts', 5, 'High');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_score, severity_level) 
VALUES (1, 2, 'Test performance', 3, 'Medium');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_score, severity_level) 
VALUES (1, 1, 'Cleanup legacy data', 4, 'Low');

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_count INTEGER DEFAULT 0;

UPDATE users_profiles SET internal_rank = 1 WHERE username = 'jdoe';
UPDATE users_profiles SET internal_rank = 2 WHERE username = 'asmith';
UPDATE projects SET version_number = '1.0.0' WHERE project_name = 'Database Migration';

GRANT manager_role TO analyst_user;

COMMENT ON TABLE projects IS 'Stores all active and archived projects';
COMMENT ON COLUMN projects.priority_level IS 'Ranked from 0 to 10';
COMMENT ON COLUMN users_profiles.access_level IS '1 for standard, 9 for admin';

INSERT INTO company_departments (department_name, budget_allocation, office_location, manager_name, hq_code) 
VALUES ('HR', 150000.00, 'Hamburg', 'Hans Human', 'DE-03');

INSERT INTO company_departments (department_name, budget_allocation, office_location, manager_name, hq_code) 
VALUES ('Finance', 250000.00, 'Frankfurt', 'Fritz Money', 'DE-04');

INSERT INTO users_profiles (username, email, department_id, bio) 
VALUES ('hr_lead', 'hr.lead@example.com', 3, 'HR Department Manager');

INSERT INTO users_profiles (username, email, department_id, bio) 
VALUES ('f_lead', 'f.lead@example.com', 4, 'Financial Analyst');

INSERT INTO projects (project_name, department_id, owner_id, start_date, status) 
VALUES ('Compliance Review', 3, 3, '2023-11-01', 'Planned');

INSERT INTO projects (project_name, department_id, owner_id, start_date, status) 
VALUES ('Annual Audit', 4, 4, '2023-12-01', 'Planned');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_score, severity_level) 
VALUES (2, 3, 'Verify compliance logs', 2, 'Medium');

INSERT INTO project_tasks (project_id, assigned_user_id, task_description, complexity_score, severity_level) 
VALUES (3, 4, 'Check annual receipts', 5, 'High');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

SELECT count(*) FROM users_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM company_departments;
SELECT count(*) FROM project_tasks;