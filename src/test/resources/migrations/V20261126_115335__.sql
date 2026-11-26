DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Berlin', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Finance', 'Tokyo', 350000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Operations', 'San Francisco', 400000.00);

INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('alice_eng', 'alice@company.com', 1, 'Senior Software Engineer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('bob_hr', 'bob@company.com', 2, 'HR Specialist');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('charlie_mkt', 'charlie@company.com', 3, 'Campaign Manager');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('dave_fin', 'dave@company.com', 4, 'Financial Analyst');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('eve_ops', 'eve@company.com', 5, 'Operations Lead');

INSERT INTO projects (project_code, title, description, start_date, manager_id, status) VALUES ('PRJ-001', 'Cloud Migration', 'Migrating legacy systems', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_code, title, description, start_date, manager_id, status) VALUES ('PRJ-002', 'Annual Hiring', 'Recruitment drive', '2023-02-15', 2, 'Planned');
INSERT INTO projects (project_code, title, description, start_date, manager_id, status) VALUES ('PRJ-003', 'Q4 Campaign', 'Marketing strategy', '2023-03-10', 3, 'Active');
INSERT INTO projects (project_code, title, description, start_date, manager_id, status) VALUES ('PRJ-004', 'Budget Audit', 'Internal fiscal review', '2023-04-05', 4, 'On Hold');
INSERT INTO projects (project_code, title, description, start_date, manager_id, status) VALUES ('PRJ-005', 'Office Move', 'Relocating to downtown', '2023-05-20', 5, 'Planning');

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Server Setup', 1, 40, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (1, 'Database Config', 2, 20, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (2, 'Job Posting', 1, 10, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (3, 'Ad Spend Analysis', 1, 30, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (4, 'Tax Documentation', 1, 50, 4);

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Hiring Manager');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Media Planner');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 4, 'Lead Auditor');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 5, 'Logistics Lead');

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN due_date DATE DEFAULT CURRENT_DATE + INTERVAL '7 days';
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;

UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 60 WHERE project_id = 3;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 4;
UPDATE projects SET progress_percentage = 5 WHERE project_id = 5;

UPDATE user_profiles SET internal_rank = 5 WHERE username = 'alice_eng';
UPDATE user_profiles SET internal_rank = 3 WHERE username = 'bob_hr';
UPDATE user_profiles SET internal_rank = 4 WHERE username = 'charlie_mkt';
UPDATE user_profiles SET internal_rank = 4 WHERE username = 'dave_fin';
UPDATE user_profiles SET internal_rank = 5 WHERE username = 'eve_ops';

UPDATE project_tasks SET completed = TRUE WHERE priority = 1 AND project_id = 1;

-- Final cleanup and indexing for performance simulation
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_user_dept ON user_profiles(department_id);
CREATE INDEX idx_task_assignment ON project_tasks(assigned_to);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_dept_name ON departments(department_name);