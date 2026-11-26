DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS user_alice;
DROP ROLE IF EXISTS user_bob;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    notes TEXT,
    regional_code INTEGER,
    audit_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_type VARCHAR(50),
    joined_date DATE,
    phone_number VARCHAR(20),
    office_address TEXT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER,
    emergency_contact VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    project_code VARCHAR(50),
    description TEXT,
    milestone_count INTEGER,
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    internal_ref VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    priority_order INTEGER,
    comments TEXT,
    dependencies_list TEXT,
    submission_status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description TEXT,
    joined_on DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, user_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER user_alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER user_bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO user_alice;
GRANT developer_role TO user_bob;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON departments TO developer_role;

INSERT INTO departments (name, budget, location_code, manager_name) VALUES ('Engineering', 500000.00, 'US-NY', 'John Doe');
INSERT INTO departments (name, budget, location_code, manager_name) VALUES ('Human Resources', 150000.00, 'US-CA', 'Jane Smith');
INSERT INTO departments (name, budget, location_code, manager_name) VALUES ('Marketing', 300000.00, 'US-TX', 'Robert Brown');
INSERT INTO departments (name, budget, location_code, manager_name) VALUES ('Sales', 400000.00, 'US-FL', 'Emily Davis');
INSERT INTO departments (name, budget, location_code, manager_name) VALUES ('Finance', 250000.00, 'US-WA', 'Michael Wilson');

INSERT INTO users (username, email, department_id, first_name, last_name, role_type) VALUES ('alice_mgr', 'alice@company.com', 1, 'Alice', 'Manager', 'Manager');
INSERT INTO users (username, email, department_id, first_name, last_name, role_type) VALUES ('bob_dev', 'bob@company.com', 1, 'Bob', 'Developer', 'Developer');

INSERT INTO projects (project_name, status, budget_allocated, manager_id) VALUES ('Alpha Migration', 'Active', 100000.00, 1);
INSERT INTO projects (project_name, status, budget_allocated, manager_id) VALUES ('Beta Release', 'Planning', 50000.00, 1);

INSERT INTO tasks (project_id, task_name, assigned_user_id, estimated_hours) VALUES (1, 'Setup DB', 2, 10);
INSERT INTO tasks (project_id, task_name, assigned_user_id, estimated_hours) VALUES (1, 'Schema Creation', 2, 20);

INSERT INTO project_members (project_id, user_id, role_description, joined_on) VALUES (1, 2, 'Lead Developer', '2023-01-01');

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER;

UPDATE departments SET budget = budget * 1.1 WHERE id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE users SET is_verified = TRUE WHERE id = 1;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;
UPDATE project_members SET hours_logged = 40 WHERE user_id = 2;

CREATE VIEW active_projects AS SELECT * FROM projects WHERE status = 'Active';
CREATE VIEW engineering_users AS SELECT * FROM users WHERE department_id = 1;
CREATE VIEW high_budget_departments AS SELECT * FROM departments WHERE budget > 200000;
CREATE VIEW recent_tasks AS SELECT * FROM tasks WHERE due_date > CURRENT_DATE;
CREATE VIEW project_assignment_summary AS SELECT p.project_name, u.username FROM projects p JOIN project_members pm ON p.id = pm.project_id JOIN users u ON u.id = pm.user_id;

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON users FROM PUBLIC;
REVOKE ALL ON project_members FROM PUBLIC;

GRANT SELECT ON active_projects TO developer_role;
GRANT SELECT ON engineering_users TO manager_role;
GRANT SELECT ON high_budget_departments TO manager_role;
GRANT SELECT ON recent_tasks TO developer_role;
GRANT SELECT ON project_assignment_summary TO manager_role;

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_on SET DEFAULT CURRENT_DATE;

DELETE FROM tasks WHERE estimated_hours < 0;
DELETE FROM project_members WHERE hours_logged < 0;
DELETE FROM projects WHERE budget_allocated < 0;
DELETE FROM users WHERE id NOT IN (SELECT DISTINCT user_id FROM project_members) AND role_type = 'Developer';
DELETE FROM departments WHERE id NOT IN (SELECT DISTINCT department_id FROM users);

COMMIT;