DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_prod;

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
    salary_level INTEGER,
    hire_date DATE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON projects TO manager_role;
GRANT SELECT ON users_profiles TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT manager_role TO app_user_prod;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);

INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 50000.00, 'In Progress');
INSERT INTO projects (name, budget, status) VALUES ('Database Upgrade', 25000.00, 'Planned');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Migrate RDS', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Patch PostgreSQL', 1, 10);

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20) DEFAULT 'v1.0';
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;

UPDATE users_profiles SET internal_rank = 5 WHERE username = 'bob_mgr';
UPDATE project_tasks SET difficulty_level = 3 WHERE priority = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');

CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_user_dept ON users_profiles(department_id);
CREATE INDEX idx_proj_status ON projects(status);

INSERT INTO departments (name, code) VALUES ('R&D', 'RD');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('IT', 'IT');

INSERT INTO users_profiles (username, email, department_id) VALUES ('dave_qa', 'dave@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('eve_sales', 'eve@company.com', 2);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Verify Schema', 2, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Backup Data', 3, 5);

UPDATE projects SET version_tag = 'v1.1' WHERE name = 'Cloud Migration';
UPDATE projects SET status = 'Completed' WHERE id = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Project Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Tester');

ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(18, 2) DEFAULT 0.00;

UPDATE departments SET budget_limit = 100000.00 WHERE code = 'ENG';
UPDATE departments SET budget_limit = 50000.00 WHERE code = 'SLS';

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Review', 3, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Rollout', 1, 10);

UPDATE users_profiles SET bio = 'Senior Software Architect' WHERE username = 'alice_dev';
UPDATE users_profiles SET bio = 'Department Lead' WHERE username = 'bob_mgr';

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'Senior Developer');

COMMIT;