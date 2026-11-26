DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    phone_number VARCHAR(20),
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES user_profiles(id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Design', 'DSN');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);

INSERT INTO projects (title, description, budget, department_id) VALUES ('Database Migration', 'Migrate to PG 16', 50000.00, 1);
INSERT INTO projects (title, description, budget, department_id) VALUES ('UI Refresh', 'Update CSS assets', 25000.00, 3);

INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 1, 'Analyze Schema', 1, 10);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (1, 2, 'Run Scripts', 2, 20);
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours) VALUES (2, 1, 'Draft Mockups', 1, 5);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN full_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO departments (name, code, budget_limit) VALUES ('HR', 'HRM', 10000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Legal', 'LEG', 20000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Finance', 'FIN', 30000.00);

INSERT INTO user_profiles (username, email, full_name, department_id) VALUES ('charlie', 'charlie@company.com', 'Charlie Brown', 2);
INSERT INTO user_profiles (username, email, full_name, department_id) VALUES ('diana', 'diana@company.com', 'Diana Prince', 3);

UPDATE projects SET version_tag = 'v1.0.0' WHERE status = 'planned';
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE priority = 1;
UPDATE user_profiles SET full_name = 'Alice Smith' WHERE username = 'alice';
UPDATE user_profiles SET full_name = 'Bob Builder' WHERE username = 'bob';
UPDATE departments SET budget_limit = 50000.00 WHERE code = 'ENG';

INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 2, 'Lead', 40);
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (2, 1, 'Support', 10);

INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours, due_date) VALUES (2, 2, 'Final Review', 3, 5, CURRENT_DATE + INTERVAL '14 days');
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours, due_date) VALUES (1, 1, 'Cleanup', 2, 2, CURRENT_DATE + INTERVAL '3 days');

ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);

UPDATE departments SET manager_name = 'Manager A' WHERE code = 'ENG';
UPDATE departments SET manager_name = 'Manager B' WHERE code = 'PRD';
UPDATE departments SET manager_name = 'Manager C' WHERE code = 'DSN';
UPDATE departments SET manager_name = 'Manager D' WHERE code = 'HRM';
UPDATE departments SET manager_name = 'Manager E' WHERE code = 'LEG';
UPDATE departments SET manager_name = 'Manager F' WHERE code = 'FIN';

UPDATE user_profiles SET office_location = 'HQ-NewYork' WHERE username = 'alice';
UPDATE user_profiles SET office_location = 'HQ-London' WHERE username = 'bob';
UPDATE user_profiles SET office_location = 'Remote' WHERE username = 'charlie';

INSERT INTO projects (title, description, budget, department_id, status, version_tag, contact_email) VALUES ('Cloud Infra', 'AWS migration', 100000.00, 1, 'active', 'v2.0.0', 'admin@company.com');
INSERT INTO project_tasks (project_id, assignee_id, title, priority, estimated_hours, due_date, details) VALUES (3, 2, 'Provision VPC', 1, 40, CURRENT_DATE + INTERVAL '30 days', 'Initial setup');

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM developer_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT INSERT, UPDATE ON project_tasks TO developer_role;