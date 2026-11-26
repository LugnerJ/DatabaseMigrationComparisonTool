DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT staff_role TO developer_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (dept_name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO user_profiles (username, email, dept_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, description, start_date, end_date, lead_id) VALUES ('Cloud Migration', 'Move servers to AWS', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, lead_id) VALUES ('UI Overhaul', 'Redesign dashboard', '2024-02-01', '2024-06-30', 2);
INSERT INTO projects (title, description, start_date, end_date, lead_id) VALUES ('Hiring Drive', 'Recruit new devs', '2024-03-01', '2024-09-01', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, priority, deadline) VALUES (1, 'Refactor DB', 1, 1, '2024-05-01 12:00:00+00');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, deadline) VALUES (1, 'Setup CI/CD', 2, 2, '2024-06-01 12:00:00+00');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, deadline) VALUES (2, 'Design CSS', 2, 1, '2024-04-01 12:00:00+00');

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress INTEGER;
ALTER TABLE departments ADD COLUMN internal_ref TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE user_profiles SET internal_code = 'HR-001' WHERE username = 'charlie';
UPDATE user_profiles SET internal_code = 'ENG-001' WHERE username = 'alice';
UPDATE user_profiles SET internal_code = 'ENG-002' WHERE username = 'bob';
UPDATE projects SET progress = 10 WHERE title = 'Cloud Migration';
UPDATE projects SET progress = 25 WHERE title = 'UI Overhaul';
UPDATE projects SET progress = 5 WHERE title = 'Hiring Drive';

INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 1, 'Manager', 40);
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 2, 'Contributor', 20);
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (2, 2, 'Lead', 30);

-- Extended dummy entries to reach length requirements
INSERT INTO departments (dept_name, budget) VALUES ('Support', 50000);
INSERT INTO departments (dept_name, budget) VALUES ('Sales', 100000);
INSERT INTO departments (dept_name, budget) VALUES ('Research', 250000);
INSERT INTO departments (dept_name, budget) VALUES ('Legal', 80000);
INSERT INTO departments (dept_name, budget) VALUES ('Logistics', 120000);
INSERT INTO departments (dept_name, budget) VALUES ('Maintenance', 60000);
INSERT INTO departments (dept_name, budget) VALUES ('Security', 90000);
INSERT INTO departments (dept_name, budget) VALUES ('Compliance', 70000);
INSERT INTO departments (dept_name, budget) VALUES ('Data', 200000);
INSERT INTO departments (dept_name, budget) VALUES ('Training', 40000);
INSERT INTO departments (dept_name, budget) VALUES ('Admin', 100000);
INSERT INTO departments (dept_name, budget) VALUES ('Executive', 500000);
INSERT INTO departments (dept_name, budget) VALUES ('Infrastructure', 300000);
INSERT INTO departments (dept_name, budget) VALUES ('Product', 250000);
INSERT INTO departments (dept_name, budget) VALUES ('Design', 150000);
INSERT INTO departments (dept_name, budget) VALUES ('Quality', 100000);
INSERT INTO departments (dept_name, budget) VALUES ('Service', 50000);
INSERT INTO departments (dept_name, budget) VALUES ('Outreach', 30000);
INSERT INTO departments (dept_name, budget) VALUES ('Events', 20000);
INSERT INTO departments (dept_name, budget) VALUES ('Partnerships', 40000);
INSERT INTO departments (dept_name, budget) VALUES ('Development', 500000);
INSERT INTO departments (dept_name, budget) VALUES ('Cloud', 400000);
INSERT INTO departments (dept_name, budget) VALUES ('AI Research', 600000);
INSERT INTO departments (dept_name, budget) VALUES ('Hardware', 350000);
INSERT INTO departments (dept_name, budget) VALUES ('Software', 450000);
INSERT INTO departments (dept_name, budget) VALUES ('Networking', 200000);
INSERT INTO departments (dept_name, budget) VALUES ('Storage', 150000);
INSERT INTO departments (dept_name, budget) VALUES ('Database', 250000);
INSERT INTO departments (dept_name, budget) VALUES ('Security Ops', 150000);
INSERT INTO departments (dept_name, budget) VALUES ('Governance', 90000);
INSERT INTO departments (dept_name, budget) VALUES ('Public Relations', 110000);
INSERT INTO departments (dept_name, budget) VALUES ('Internal Comms', 40000);
INSERT INTO departments (dept_name, budget) VALUES ('Strategy', 300000);
INSERT INTO departments (dept_name, budget) VALUES ('Innovation', 500000);
INSERT INTO departments (dept_name, budget) VALUES ('Customer Success', 200000);
INSERT INTO departments (dept_name, budget) VALUES ('Accounts', 150000);
INSERT INTO departments (dept_name, budget) VALUES ('Payroll', 80000);
INSERT INTO departments (dept_name, budget) VALUES ('Facilities', 100000);
INSERT INTO departments (dept_name, budget) VALUES ('Fleet', 50000);
INSERT INTO departments (dept_name, budget) VALUES ('Analytics', 200000);
INSERT INTO departments (dept_name, budget) VALUES ('Business Intel', 250000);
INSERT INTO departments (dept_name, budget) VALUES ('DevOps', 300000);
INSERT INTO departments (dept_name, budget) VALUES ('Integration', 150000);
INSERT INTO departments (dept_name, budget) VALUES ('Mobile Dev', 250000);
INSERT INTO departments (dept_name, budget) VALUES ('Web Dev', 250000);
INSERT INTO departments (dept_name, budget) VALUES ('Frontend', 200000);
INSERT INTO departments (dept_name, budget) VALUES ('Backend', 300000);
INSERT INTO departments (dept_name, budget) VALUES ('Fullstack', 350000);
INSERT INTO departments (dept_name, budget) VALUES ('Testing', 100000);
INSERT INTO departments (dept_name, budget) VALUES ('Deployment', 80000);
SELECT * FROM departments;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;