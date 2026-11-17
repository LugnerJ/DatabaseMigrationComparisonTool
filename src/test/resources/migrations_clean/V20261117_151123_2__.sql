DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_guest;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    location_id INTEGER,
    active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    joined_date DATE DEFAULT CURRENT_DATE,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users(id),
    budget_allocated NUMERIC(15, 2) DEFAULT 0.00,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    status VARCHAR(20) DEFAULT 'todo',
    estimated_hours INTEGER DEFAULT 0,
    actual_hours INTEGER DEFAULT 0
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_guest;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 150000.00);

INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'john.doe@example.com', 'John', 'Doe', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('asmith', 'alice.smith@example.com', 'Alice', 'Smith', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bwayne', 'bruce.wayne@example.com', 'Bruce', 'Wayne', 2);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('ckent', 'clark.kent@example.com', 'Clark', 'Kent', 3);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('dprince', 'diana.prince@example.com', 'Diana', 'Prince', 4);

INSERT INTO projects (title, description, start_date, status, owner_id, budget_allocated) VALUES ('Migration Alpha', 'System database migration', '2023-01-01', 'active', 1, 50000.00);
INSERT INTO projects (title, description, start_date, status, owner_id, budget_allocated) VALUES ('Project Beta', 'New feature rollout', '2023-02-01', 'planned', 2, 25000.00);
INSERT INTO projects (title, description, start_date, status, owner_id, budget_allocated) VALUES ('Project Gamma', 'Legacy cleanup', '2023-03-01', 'completed', 3, 10000.00);

INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 1, 'Initial Schema Design', 'done', 20);
INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Data Extraction', 'in-progress', 40);
INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 3, 'Requirement Gathering', 'todo', 30);
INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 4, 'Frontend Mockups', 'todo', 50);
INSERT INTO project_tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (3, 5, 'Archiving Docs', 'done', 15);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(30);

UPDATE departments SET budget = budget * 1.10 WHERE code = 'ENG';
UPDATE users SET role = 'admin' WHERE username = 'jdoe';
UPDATE projects SET status = 'on-hold' WHERE budget_allocated > 40000;
UPDATE project_tasks SET actual_hours = estimated_hours WHERE status = 'done';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'ckent';

DELETE FROM project_tasks WHERE status = 'todo' AND estimated_hours < 5;
DELETE FROM project_members WHERE role_in_project = 'observer';

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (3, 4, 'Analyst');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 5, 'Designer');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, actor) VALUES ('users', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, actor) VALUES ('projects', 'UPDATE', 'jdoe');
INSERT INTO audit_log (table_name, action_type, actor) VALUES ('departments', 'INSERT', 'system');
INSERT INTO audit_log (table_name, action_type, actor) VALUES ('project_tasks', 'DELETE', 'asmith');
INSERT INTO audit_log (table_name, action_type, actor) VALUES ('users', 'UPDATE', 'admin');

ALTER TABLE departments ADD COLUMN location_code CHAR(3);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);