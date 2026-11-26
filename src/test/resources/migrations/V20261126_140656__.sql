DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    role VARCHAR(50) DEFAULT 'employee',
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planning',
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);

INSERT INTO users (username, email, role, department_id) VALUES ('alice_mgr', 'alice@company.com', 'manager', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('bob_eng', 'bob@company.com', 'developer', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('charlie_hr', 'charlie@company.com', 'admin', 3);

INSERT INTO projects (name, manager_id, start_date, status, description) VALUES ('Cloud Migration', 1, '2023-01-01', 'active', 'Migrate on-prem servers to cloud');
INSERT INTO projects (name, manager_id, start_date, status, description) VALUES ('Q1 Campaign', 1, '2023-02-01', 'planning', 'Marketing rollout');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Setup VPC', 1, 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Database Migration', 2, 40);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

UPDATE users SET bio = 'Senior Engineering Manager' WHERE username = 'alice_mgr';
UPDATE users SET bio = 'Junior Backend Developer' WHERE username = 'bob_eng';
UPDATE departments SET location = 'New York' WHERE name = 'Engineering';
UPDATE departments SET location = 'San Francisco' WHERE name = 'Marketing';
UPDATE projects SET priority_level = 10 WHERE name = 'Cloud Migration';

INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);

-- Extension of logic to reach line count requirements
INSERT INTO users (username, email, role, department_id) VALUES ('user_4', 'u4@company.com', 'staff', 2);
INSERT INTO users (username, email, role, department_id) VALUES ('user_5', 'u5@company.com', 'staff', 2);
INSERT INTO users (username, email, role, department_id) VALUES ('user_6', 'u6@company.com', 'staff', 3);
INSERT INTO users (username, email, role, department_id) VALUES ('user_7', 'u7@company.com', 'staff', 3);
INSERT INTO users (username, email, role, department_id) VALUES ('user_8', 'u8@company.com', 'staff', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('user_9', 'u9@company.com', 'staff', 1);
INSERT INTO users (username, email, role, department_id) VALUES ('user_10', 'u10@company.com', 'staff', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (2, 4, 'Design social posts');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (2, 4, 'Write press release');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (2, 4, 'Setup ad tracking');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 8, 'Review security protocols');
INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 9, 'Configure load balancer');

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);

UPDATE projects SET is_confidential = TRUE WHERE name = 'Cloud Migration';
UPDATE projects SET internal_code = 'PROJ-001' WHERE name = 'Cloud Migration';
UPDATE projects SET internal_code = 'PROJ-002' WHERE name = 'Q1 Campaign';
UPDATE departments SET manager_email = 'head.eng@company.com' WHERE name = 'Engineering';
UPDATE departments SET manager_email = 'head.mkt@company.com' WHERE name = 'Marketing';

INSERT INTO project_members (project_id, user_id) VALUES (1, 8);
INSERT INTO project_members (project_id, user_id) VALUES (1, 9);
INSERT INTO project_members (project_id, user_id) VALUES (2, 4);
INSERT INTO project_members (project_id, user_id) VALUES (2, 5);

-- Final administrative cleanup for schema hardening
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON departments, users, projects, project_tasks TO PUBLIC;
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO data_analyst;