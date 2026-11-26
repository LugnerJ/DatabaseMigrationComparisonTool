DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    bio TEXT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(12, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO junior_dev_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');

INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('alice_mgr', 'alice@company.com', 1, 95000);
INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('bob_dev', 'bob@company.com', 1, 75000);
INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('charlie_dev', 'charlie@company.com', 1, 72000);

INSERT INTO projects (title, budget, start_date, manager_id, status) VALUES ('Cloud Migration', 50000.00, '2023-01-01', 1, 'IN_PROGRESS');
INSERT INTO projects (title, budget, start_date, manager_id, status) VALUES ('Data Analytics', 30000.00, '2023-02-01', 1, 'PLANNING');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Setup Servers', 1, 2, '2023-06-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Configure Networking', 2, 3, '2023-06-15');

ALTER TABLE users_profiles ADD COLUMN internal_rank VARCHAR(20) DEFAULT 'JUNIOR';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 1000000.00;

UPDATE users_profiles SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE budget < 40000;
UPDATE project_tasks SET priority = 3 WHERE priority = 2;

INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('dave_dev', 'dave@company.com', 1, 70000);
INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('eve_hr', 'eve@company.com', 2, 80000);

INSERT INTO projects (title, budget, start_date, manager_id, status) VALUES ('Office Renovation', 10000.00, '2023-03-01', 5, 'STARTED');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Clean Data', 1, 2, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Build Dashboard', 1, 3, '2023-08-01');

UPDATE users_profiles SET is_admin = TRUE WHERE username = 'alice_mgr';
UPDATE users_profiles SET internal_rank = 'SENIOR' WHERE salary > 80000;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Support');

UPDATE project_tasks SET completed = TRUE WHERE id = 1;

INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Support', 'SPT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

UPDATE departments SET budget_limit = 2000000.00 WHERE code = 'ENG';

INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('frank_ops', 'frank@company.com', 7, 65000);

DELETE FROM project_tasks WHERE task_name = 'Placeholder';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Finalize Audit', 1, 1, '2023-12-31');

UPDATE projects SET budget = budget + 5000 WHERE title LIKE '%Migration%';

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Analyst');

UPDATE users_profiles SET bio = 'Senior Systems Architect' WHERE username = 'alice_mgr';

INSERT INTO departments (name, code) VALUES ('Security', 'SEC');

UPDATE users_profiles SET department_id = 8 WHERE username = 'dave_dev';

ALTER TABLE project_tasks ADD COLUMN description TEXT;

UPDATE project_tasks SET description = 'High priority system task' WHERE priority = 1;

INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('grace_sec', 'grace@company.com', 8, 90000);

UPDATE users_profiles SET internal_rank = 'LEAD' WHERE username = 'alice_mgr';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Security Hardening', 1, 6, '2023-11-01');

UPDATE projects SET status = 'ARCHIVED' WHERE status = 'COMPLETED';

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Security Lead');

UPDATE users_profiles SET is_admin = TRUE WHERE username = 'eve_hr';

INSERT INTO departments (name, code) VALUES ('Facilities', 'FAC');

UPDATE projects SET budget = 12000 WHERE title = 'Office Renovation';

DELETE FROM project_members WHERE role = 'Temporary';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (3, 'Paint Walls', 3, 5, '2023-09-01');

UPDATE users_profiles SET bio = 'Handles company hiring' WHERE username = 'eve_hr';

INSERT INTO users_profiles (username, email, department_id, salary) VALUES ('heidi_fac', 'heidi@company.com', 9, 55000);

UPDATE users_profiles SET internal_rank = 'JUNIOR' WHERE department_id = 9;

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (3, 'Install Furniture', 2, 7, '2023-09-15');

UPDATE projects SET status = 'DELAYED' WHERE start_date < '2023-02-01' AND status = 'IN_PROGRESS';

INSERT INTO departments (name, code) VALUES ('External Affairs', 'EXT');

UPDATE users_profiles SET salary = salary + 1000 WHERE internal_rank = 'JUNIOR';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'External Review', 2, 4, '2023-10-01');

UPDATE users_profiles SET bio = 'Marketing expert' WHERE username = 'charlie_dev';

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Consultant');

UPDATE projects SET budget = 35000 WHERE id = 2;

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Documentation', 3, 2, '2023-12-01');

UPDATE users_profiles SET salary = 110000 WHERE username = 'alice_mgr';

INSERT INTO departments (name, code) VALUES ('Executive', 'EXEC');

UPDATE users_profiles SET department_id = 11 WHERE username = 'alice_mgr';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Sign Contracts', 1, 1, '2023-11-15');

UPDATE projects SET status = 'ACTIVE' WHERE status = 'PLANNING';

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Approver');

UPDATE users_profiles SET internal_rank = 'DIRECTOR' WHERE department_id = 11;

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Final Polish', 3, 3, '2023-12-20');

UPDATE users_profiles SET bio = 'CEO' WHERE username = 'alice_mgr';

INSERT INTO departments (name, code) VALUES ('Global Ops', 'GOPS');

UPDATE users_profiles SET salary = 60000 WHERE username = 'heidi_fac';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (3, 'Final Inspection', 1, 7, '2023-10-05');

UPDATE projects SET version_number = 2 WHERE title = 'Cloud Migration';

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 7, 'Supervisor');

UPDATE users_profiles SET internal_rank = 'MID' WHERE username = 'bob_dev';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Presentation Prep', 2, 4, '2023-10-20');

UPDATE projects SET status = 'COMPLETED' WHERE id = 3;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Assistant');

UPDATE users_profiles SET salary = 73000 WHERE username = 'dave_dev';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Post-Launch Survey', 3, 3, '2024-01-05');

UPDATE projects SET version_number = 3 WHERE id = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Analyst');

UPDATE users_profiles SET bio = 'Junior Ops Analyst' WHERE username = 'frank_ops';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Archive Logs', 3, 6, '2024-01-10');

UPDATE projects SET budget = 36000 WHERE id = 2;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Security Compliance');

UPDATE users_profiles SET internal_rank = 'SENIOR' WHERE username = 'bob_dev';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (2, 'Final Review', 1, 1, '2023-12-15');

UPDATE projects SET status = 'ARCHIVED' WHERE id = 2;

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Final Approver');

UPDATE users_profiles SET bio = 'Operations lead' WHERE username = 'frank_ops';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Cleanup', 3, 3, '2024-01-15');

UPDATE projects SET budget = 55000 WHERE id = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Main Developer');

UPDATE users_profiles SET salary = 85000 WHERE username = 'charlie_dev';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date) VALUES (1, 'Archive', 3, 2, '2024-01-20')