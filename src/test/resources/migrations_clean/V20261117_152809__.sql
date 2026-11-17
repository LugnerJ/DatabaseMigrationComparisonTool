DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS audit_trails;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role_type VARCHAR(50),
    meta_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    action_type VARCHAR(100),
    severity_level INTEGER,
    ip_address VARCHAR(45),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    change_summary TEXT,
    changed_by VARCHAR(100),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON users TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT ON employee_logs TO manager_user;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG-001', 'Floor 1', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT-002', 'Floor 2', 250000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR-003', 'Floor 3', 100000.00);

INSERT INTO users (username, email, department_id, role_type) VALUES ('john_doe', 'john@company.com', 1, 'Manager');
INSERT INTO users (username, email, department_id, role_type) VALUES ('jane_smith', 'jane@company.com', 1, 'Developer');
INSERT INTO users (username, email, department_id, role_type) VALUES ('alex_brown', 'alex@company.com', 2, 'Analyst');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate services to AWS', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Ad Campaign', 'Q3 Social media reach', '2023-04-15', 1, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Refactor DB', 2, 40, 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, completion_percentage) VALUES (1, 'Update Security', 2, 20, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, completion_percentage) VALUES (2, 'Design Banners', 3, 15, 0);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE audit_trails ADD COLUMN operation_type VARCHAR(20);
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE audit_trails ALTER COLUMN change_time SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_logs ALTER COLUMN action_type SET NOT NULL;
ALTER TABLE users ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'private';
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_trails ADD COLUMN user_agent TEXT;
ALTER TABLE employee_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE audit_trails ADD COLUMN status_code INTEGER;
ALTER TABLE employee_logs ADD COLUMN latency_ms INTEGER;