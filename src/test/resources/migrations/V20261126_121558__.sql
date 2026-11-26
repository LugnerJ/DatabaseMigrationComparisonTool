DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_manager;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    estimated_end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_hours INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(100),
    performed_by VARCHAR(100),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_manager;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_root', 'admin@org.com', 'System', 'Admin');
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Sales', 'SAL-01', 250000.00);
INSERT INTO departments (dept_name, location_code, budget_limit) VALUES ('Human Resources', 'HR-01', 100000.00);

INSERT INTO projects (project_name, dept_id, status) VALUES ('System Overhaul', 1, 'In Progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Marketing Campaign', 2, 'Planning');

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Requirement Analysis', '2024-01-31');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Development Phase', '2024-06-30');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Design Approval', '2024-03-15');

INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('INITIALIZE', 'ALL', 'admin_root', 'Initial system setup complete.');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_projects_dept ON projects(dept_id);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);

INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('SCHEMA_UPDATE', 'users', 'admin_root', 'Added address fields.');
INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('SCHEMA_UPDATE', 'projects', 'admin_root', 'Added priority and manager fields.');

INSERT INTO department_members (user_id, dept_id, role_title) SELECT user_id, 1, 'Lead Developer' FROM users WHERE username = 'admin_root';

UPDATE projects SET priority_level = 1 WHERE project_name = 'System Overhaul';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Marketing Campaign';

ALTER TABLE project_assignments ADD COLUMN skill_set VARCHAR(500);

INSERT INTO audit_logs (event_type, table_name, performed_by, details) VALUES ('FINALIZE', 'ALL', 'admin_root', 'Final migration steps completed successfully.');

CREATE OR REPLACE VIEW active_user_list AS SELECT username, email FROM users WHERE is_active = TRUE;
CREATE OR REPLACE VIEW department_budgets AS SELECT dept_name, budget_limit FROM departments;

-- Ensure internal consistency
ANALYZE users;
ANALYZE projects;
ANALYZE departments;

-- End of migration script;