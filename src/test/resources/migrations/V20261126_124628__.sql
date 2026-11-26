DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_profiles(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND', 750000.00);

INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('jdoe', 'jdoe@corp.com', 1, 'Senior Engineer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('asmith', 'asmith@corp.com', 2, 'HR Lead');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('bwayne', 'bwayne@corp.com', 3, 'Marketing Manager');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('ckent', 'ckent@corp.com', 1, 'Systems Analyst');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('dprince', 'dprince@corp.com', 5, 'Researcher');

INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Employee Survey', 'Annual satisfaction', '2023-02-01', 2, 'Pending');
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Brand Rehaul', 'Update logos', '2023-03-01', 3, 'Active');
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('Network Upgrade', 'Upgrade fiber', '2023-04-01', 4, 'In Progress');
INSERT INTO projects (title, description, start_date, owner_id, status) VALUES ('AI Research', 'Develop ML model', '2023-05-01', 5, 'Active');

INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 1, 'Audit Inventory', '2023-06-01', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (1, 4, 'Migrate DB', '2023-07-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (2, 2, 'Draft Questions', '2023-06-15', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (3, 3, 'Design Logo', '2023-08-01', 50);
INSERT INTO project_tasks (project_id, assigned_to, title, due_date, estimated_hours) VALUES (5, 5, 'Gather Data', '2023-09-01', 100);

ALTER TABLE user_profiles ADD COLUMN internal_rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20) DEFAULT 'GENERAL';
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10) DEFAULT 'MEDIUM';
ALTER TABLE departments ADD COLUMN site_location VARCHAR(100) DEFAULT 'Remote';
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

UPDATE user_profiles SET internal_rating = 5 WHERE username = 'jdoe';
UPDATE user_profiles SET internal_rating = 4 WHERE username = 'asmith';
UPDATE user_profiles SET internal_rating = 3 WHERE username = 'bwayne';
UPDATE user_profiles SET internal_rating = 5 WHERE username = 'ckent';
UPDATE user_profiles SET internal_rating = 5 WHERE username = 'dprince';

UPDATE projects SET cost_center = 'TECH-01' WHERE id = 1;
UPDATE projects SET cost_center = 'HR-01' WHERE id = 2;
UPDATE projects SET cost_center = 'MKT-01' WHERE id = 3;
UPDATE projects SET cost_center = 'TECH-02' WHERE id = 4;
UPDATE projects SET cost_center = 'RND-01' WHERE id = 5;

UPDATE project_tasks SET priority_level = 'HIGH' WHERE id = 1;
UPDATE project_tasks SET priority_level = 'CRITICAL' WHERE id = 2;
UPDATE project_tasks SET priority_level = 'LOW' WHERE id = 3;
UPDATE project_tasks SET priority_level = 'MEDIUM' WHERE id = 4;
UPDATE project_tasks SET priority_level = 'HIGH' WHERE id = 5;

UPDATE departments SET site_location = 'New York' WHERE code = 'ENG';
UPDATE departments SET site_location = 'London' WHERE code = 'HR';
UPDATE departments SET site_location = 'Tokyo' WHERE code = 'MKT';
UPDATE departments SET site_location = 'Berlin' WHERE code = 'SLS';
UPDATE departments SET site_location = 'San Francisco' WHERE code = 'RND';

UPDATE project_members SET hours_allocated = 10;

ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_urgent = TRUE WHERE priority_level = 'CRITICAL';

ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO user_profiles (username, email, department_id, bio, internal_rating, phone_number) 
VALUES ('newuser', 'new@corp.com', 1, 'Temporary', 1, '555-0101');
UPDATE departments SET manager_id = 1 WHERE code = 'ENG';
UPDATE departments SET manager_id = 2 WHERE code = 'HR';
UPDATE departments SET manager_id = 3 WHERE code = 'MKT';
UPDATE departments SET manager_id = 4 WHERE code = 'SLS';
UPDATE departments SET manager_id = 5 WHERE code = 'RND';