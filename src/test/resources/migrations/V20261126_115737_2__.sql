DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS audit_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_data TEXT,
    full_name VARCHAR(255),
    phone_number VARCHAR(50),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT,
    version_id INTEGER DEFAULT 1,
    environment_type VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_body TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    category VARCHAR(100),
    is_urgent BOOLEAN DEFAULT FALSE,
    dependency_id INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON project_members TO audit_user;
GRANT SELECT ON project_tasks TO audit_user;

INSERT INTO users (username, email, full_name, city) VALUES ('admin_user', 'admin@sys.local', 'System Admin', 'Berlin');
INSERT INTO users (username, email, full_name, city) VALUES ('dev_user', 'dev@sys.local', 'Developer One', 'Munich');
INSERT INTO projects (owner_id, name, budget, status) VALUES (1, 'Cloud Migration', 50000.00, 'in-progress');
INSERT INTO projects (owner_id, name, budget, status) VALUES (2, 'Database Optimization', 12000.50, 'planned');
INSERT INTO project_tasks (project_id, title, estimated_hours, status) VALUES (1, 'Setup VPC', 10.0, 'open');
INSERT INTO project_tasks (project_id, title, estimated_hours, status) VALUES (1, 'Configure Load Balancer', 25.5, 'open');
INSERT INTO project_tasks (project_id, title, estimated_hours, status) VALUES (2, 'Index Tuning', 40.0, 'open');
INSERT INTO project_tasks (project_id, title, estimated_hours, status) VALUES (2, 'Query Refactoring', 15.25, 'open');

ALTER TABLE users ADD COLUMN department_name VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);

INSERT INTO users (username, email, full_name, department_name) VALUES ('pm_user', 'pm@sys.local', 'Project Manager', 'Operations');
INSERT INTO projects (owner_id, name, budget, cost_center) VALUES (3, 'Security Audit', 7500.00, 'IT-SEC-01');

UPDATE project_tasks SET sprint_name = 'Sprint 1', qa_status = 'Pending' WHERE status = 'open';
UPDATE users SET manager_id = 1 WHERE user_id = 2;
UPDATE users SET manager_id = 1 WHERE user_id = 3;

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Support');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 1, 'Admin');

UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE projects SET status = 'active' WHERE project_id = 3;

ALTER TABLE users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);

UPDATE users SET region_code = 'EU-WEST-1';
UPDATE projects SET fiscal_year = 2024;
UPDATE project_tasks SET ticket_reference = 'T-' || task_id;

INSERT INTO users (username, email, full_name, region_code) VALUES ('support_user', 'support@sys.local', 'Support Agent', 'US-EAST-1');
INSERT INTO projects (owner_id, name, status, fiscal_year) VALUES (4, 'Legacy Cleanup', 'planned', 2024);

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;

UPDATE projects SET is_confidential = TRUE WHERE name = 'Security Audit';
UPDATE projects SET internal_code = 'PRJ-' || project_id;
UPDATE project_tasks SET reviewer_id = 1;

INSERT INTO users (username, email, full_name) VALUES ('analyst_user', 'analyst@sys.local', 'Data Analyst');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 5, 'Reviewer');

COMMIT;