DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);

INSERT INTO projects (title, description, owner_id) VALUES ('Database Migration', 'Migrate to PG 16', 1);
INSERT INTO projects (title, description, owner_id) VALUES ('Campaign Q4', 'Q4 Social Media ads', 2);

INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Setup Schema', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Data Import', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 2, 'Content Creation', 15);

GRANT SELECT ON departments TO service_user_alpha;
GRANT SELECT ON users TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;

GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

UPDATE departments SET location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET location = 'Building B' WHERE name = 'Marketing';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_dev';

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_logs (table_name, action_type) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (table_name, action_type) VALUES ('projects', 'INSERT');

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;

UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE status = 'todo';

-- Ensuring structural integrity
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;

-- Final cleanup of placeholders
DELETE FROM audit_logs WHERE id < 0;

-- Additional placeholder table to extend length
CREATE TABLE configuration (
    key_name VARCHAR(100) PRIMARY KEY,
    val_data TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO configuration (key_name, val_data) VALUES ('system_version', '1.0.0');
INSERT INTO configuration (key_name, val_data) VALUES ('maintenance_mode', 'false');

ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;

-- Finalizing rights
GRANT SELECT, INSERT ON audit_logs TO service_user_alpha;
GRANT SELECT ON configuration TO service_user_alpha;
GRANT SELECT ON configuration TO service_user_beta;

-- End of migration script