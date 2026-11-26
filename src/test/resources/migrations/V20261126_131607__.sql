DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INT DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_user_id INT REFERENCES users(user_id),
    priority_rank INT DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_username VARCHAR(100),
    details TEXT
);

DROP ROLE IF EXISTS analyst_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 100000.00);

INSERT INTO users (username, email, department_id, role_level) VALUES ('alice_dev', 'alice@example.com', 1, 5);
INSERT INTO users (username, email, department_id, role_level) VALUES ('bob_mkt', 'bob@example.com', 2, 3);
INSERT INTO users (username, email, department_id, role_level) VALUES ('charlie_hr', 'charlie@example.com', 3, 2);

INSERT INTO projects (project_name, start_date, lead_user_id, priority_rank) VALUES ('Database Migration', '2023-10-01', 1, 10);
INSERT INTO projects (project_name, start_date, lead_user_id, priority_rank) VALUES ('Q4 Marketing Campaign', '2023-10-15', 2, 5);

INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Clean up old schemas', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Verify data integrity', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (2, 2, 'Prepare ad creatives', 15);

INSERT INTO audit_logs (event_type, actor_username, details) VALUES ('CREATE_TABLE', 'admin', 'Created project_tasks table');
INSERT INTO audit_logs (event_type, actor_username, details) VALUES ('CREATE_ROLE', 'admin', 'Created analyst_user role');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_clearance INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE audit_logs ADD COLUMN system_component VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);

UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_dev';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob_mkt';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE projects SET status = 'PLANNED' WHERE project_id = 2;
UPDATE departments SET is_remote = FALSE WHERE department_id = 1;
UPDATE departments SET is_remote = TRUE WHERE department_id = 2;

CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_projects_lead ON projects(lead_user_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_audit_event ON audit_logs(event_type);
CREATE INDEX idx_users_email ON users(email);

ANALYZE departments;
ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE audit_logs;