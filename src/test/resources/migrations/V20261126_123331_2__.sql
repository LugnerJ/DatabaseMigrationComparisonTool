DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES profiles(id),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES profiles(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INTEGER REFERENCES profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_level INTEGER DEFAULT 5,
    internal_notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 200000.00);

INSERT INTO profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO profiles (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 1);
INSERT INTO profiles (username, email, department_id) VALUES ('charlie_sales', 'charlie@company.com', 3);

INSERT INTO projects (title, description, manager_id, budget_allocated) VALUES ('Database Migration', 'Migrating legacy system', 2, 50000.00);
INSERT INTO projects (title, description, manager_id, budget_allocated) VALUES ('Frontend Redesign', 'Update UI components', 2, 75000.00);

INSERT INTO project_tasks (project_id, title, complexity_level) VALUES (1, 'Initial Schema Design', 8);
INSERT INTO project_tasks (project_id, title, complexity_level) VALUES (1, 'Data Migration Script', 9);
INSERT INTO project_tasks (project_id, title, complexity_level) VALUES (2, 'Login Page UI', 5);
INSERT INTO project_tasks (project_id, title, complexity_level) VALUES (2, 'Dashboard Widgets', 7);

ALTER TABLE profiles ADD COLUMN temporary_field TEXT;
ALTER TABLE profiles DROP COLUMN temporary_field;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';

UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE projects SET progress_percentage = 5 WHERE id = 2;
UPDATE project_tasks SET status = 'in-progress' WHERE id = 1;
UPDATE project_tasks SET status = 'in-progress' WHERE id = 3;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 1, 'Developer');

INSERT INTO departments (name, budget) SELECT name || '_copy', budget FROM departments;
INSERT INTO profiles (username, email, department_id) VALUES ('extra_user_1', 'extra1@company.com', 1);
INSERT INTO profiles (username, email, department_id) VALUES ('extra_user_2', 'extra2@company.com', 2);

UPDATE project_tasks SET priority_label = 'high' WHERE complexity_level > 7;
UPDATE project_tasks SET priority_label = 'low' WHERE complexity_level < 4;

DELETE FROM project_tasks WHERE title = 'Cleanup';

ALTER TABLE profiles RENAME COLUMN bio TO profile_description;
ALTER TABLE profiles RENAME COLUMN profile_description TO bio;

INSERT INTO departments (name, budget) VALUES ('Operations', 100000.00);
INSERT INTO profiles (username, email, department_id) VALUES ('ops_guy', 'ops@company.com', 6);

UPDATE projects SET budget_allocated = budget_allocated + 1000.00 WHERE budget_allocated < 60000.00;
UPDATE profiles SET is_active = FALSE WHERE username = 'charlie_sales';

INSERT INTO project_tasks (project_id, title, status, complexity_level) VALUES (1, 'Final Review', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, complexity_level) VALUES (2, 'QA Testing', 'pending', 6);

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_archived = TRUE WHERE id = 2;

INSERT INTO profiles (username, email, department_id) VALUES ('new_hire_1', 'new1@company.com', 1);
INSERT INTO profiles (username, email, department_id) VALUES ('new_hire_2', 'new2@company.com', 2);
INSERT INTO profiles (username, email, department_id) VALUES ('new_hire_3', 'new3@company.com', 3);
INSERT INTO profiles (username, email, department_id) VALUES ('new_hire_4', 'new4@company.com', 4);
INSERT INTO profiles (username, email, department_id) VALUES ('new_hire_5', 'new5@company.com', 5);

UPDATE departments SET budget = budget * 1.05 WHERE id IN (1, 2, 3);
UPDATE project_tasks SET complexity_level = complexity_level + 1 WHERE status = 'open';

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Manager');

UPDATE projects SET priority = 2 WHERE id = 1;
UPDATE projects SET priority = 3 WHERE id = 2;

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation', 'backlog');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Documentation', 'backlog');