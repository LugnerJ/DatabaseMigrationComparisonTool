DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'San Francisco', 1000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Alpha Phase', 'In Progress', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Database Schema Design', 'Define the core entities for the system', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'API Documentation', 'Write swagger specs', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Starting the schema work now.');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Backend Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN attachment_url VARCHAR(512);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(id);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Diana', 'Prince', 'diana@company.com', 92000);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Beta Phase', 'Planning', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (2, 'Policy Update', 'Review company guidelines', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Initial review complete.');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Coordinator');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 2, 'Analyst');
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN original_content TEXT;
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Edward', 'Norton', 'edward@company.com', 88000);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Gamma Phase', 'Completed', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (3, 'Post-Launch Audit', 'Check performance metrics', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 5, 'Audit results are positive.');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (5, 3, 'Lead Auditor');
ALTER TABLE tasks ADD COLUMN blocked_by_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN color_tag VARCHAR(7);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE employees ADD COLUMN avatar_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN system_log_entry BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_routing_number INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN ip_whitelist TEXT;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255)