DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_developer;
DROP ROLE IF EXISTS senior_developer;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255),
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login_date DATE,
    employee_grade INTEGER,
    salary_scale INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(id),
    start_date DATE,
    deadline DATE,
    is_internal BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    priority SMALLINT,
    assignee_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE ROLE analyst_role;
CREATE ROLE junior_developer;
CREATE ROLE senior_developer;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO alice_user;
GRANT senior_developer TO bob_user;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO senior_developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO senior_developer;
GRANT SELECT ON user_profiles TO analyst_role;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level SMALLINT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
INSERT INTO departments (name, cost_center, budget) VALUES ('Engineering', 1001, 500000.00);
INSERT INTO departments (name, cost_center, budget) VALUES ('Data Science', 1002, 750000.00);
INSERT INTO departments (name, cost_center, budget) VALUES ('Operations', 1003, 300000.00);
INSERT INTO user_profiles (username, email, department_id, employee_grade) VALUES ('alice_dev', 'alice@company.com', 1, 5);
INSERT INTO user_profiles (username, email, department_id, employee_grade) VALUES ('bob_analyst', 'bob@company.com', 2, 4);
INSERT INTO projects (title, manager_id, start_date, deadline, estimated_hours) VALUES ('Cloud Migration', 1, '2023-01-01', '2023-12-31', 1200);
INSERT INTO projects (title, manager_id, start_date, deadline, estimated_hours) VALUES ('Data Warehouse Update', 2, '2023-02-01', '2023-11-30', 800);
INSERT INTO project_tasks (project_id, description, priority, status) VALUES (1, 'Refactor API', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, description, priority, status) VALUES (2, 'Cleanup Tables', 2, 'OPEN');
UPDATE user_profiles SET bio = 'Senior developer with 10 years experience' WHERE username = 'alice_dev';
UPDATE projects SET risk_level = 3 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_approved = TRUE WHERE budget_approved IS NULL;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE status = 'OPEN';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN managed_by INTEGER;
ALTER TABLE departments ADD COLUMN primary_tech_stack VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN weekly_meeting_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;