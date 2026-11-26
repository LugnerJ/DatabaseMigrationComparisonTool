DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    lead_user_id INT REFERENCES user_profiles(id),
    priority_level INT DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role_type VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES user_profiles(id),
    task_name VARCHAR(255),
    details TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    due_date TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE project_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO project_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Design', 200000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Research', 450000.00);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_des', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('dave_mark', 'dave@company.com', 4);
INSERT INTO user_profiles (username, email, department_id) VALUES ('eve_res', 'eve@company.com', 5);

INSERT INTO projects (title, description, lead_user_id, budget_allocated) VALUES ('Database Migration', 'Migrate old clusters', 1, 50000.00);
INSERT INTO projects (title, description, lead_user_id, budget_allocated) VALUES ('UI Refresh', 'Update design system', 2, 25000.00);
INSERT INTO projects (title, description, lead_user_id, budget_allocated) VALUES ('Employee Portal', 'New HR dashboard', 3, 15000.00);
INSERT INTO projects (title, description, lead_user_id, budget_allocated) VALUES ('Q4 Campaign', 'Marketing blitz', 4, 100000.00);
INSERT INTO projects (title, description, lead_user_id, budget_allocated) VALUES ('AI Research', 'Machine learning study', 5, 200000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup Schema', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Migration Scripts', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (2, 2, 'Color Palette', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (3, 3, 'Permissions', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (4, 4, 'Ad Copy', 12);

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Remote';
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10) DEFAULT 'Low';
ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;

UPDATE user_profiles SET internal_id = 'EMP001' WHERE username = 'alice_dev';
UPDATE user_profiles SET internal_id = 'EMP002' WHERE username = 'bob_des';
UPDATE projects SET status = 'active' WHERE id = 1;
UPDATE projects SET status = 'completed' WHERE id = 2;
UPDATE departments SET location = 'New York' WHERE id = 1;

INSERT INTO project_members (project_id, user_id, role_type, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_members (project_id, user_id, role_type, hours_allocated) VALUES (2, 2, 'Contributor', 50);
INSERT INTO project_members (project_id, user_id, role_type, hours_allocated) VALUES (3, 3, 'Manager', 20);
INSERT INTO project_members (project_id, user_id, role_type, hours_allocated) VALUES (4, 4, 'Contributor', 80);
INSERT INTO project_members (project_id, user_id, role_type, hours_allocated) VALUES (5, 5, 'Lead', 150);

ALTER TABLE projects RENAME COLUMN deadline TO end_date;
ALTER TABLE user_profiles RENAME COLUMN last_login TO last_active;
ALTER TABLE departments RENAME COLUMN budget TO annual_budget;
ALTER TABLE project_tasks RENAME COLUMN task_name TO title;
ALTER TABLE project_members RENAME COLUMN joined_date TO start_date;