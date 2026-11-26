DROP TABLE IF EXISTS project_comments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(18, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_comments (
    comment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    is_primary BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_comments TO project_manager;

GRANT SELECT ON users TO analyst;
GRANT SELECT ON departments TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON tasks TO analyst;

INSERT INTO users (username, email, full_name, account_balance) VALUES ('admin', 'admin@corp.com', 'System Admin', 0.00);
INSERT INTO users (username, email, full_name, account_balance) VALUES ('bob_mgr', 'bob@corp.com', 'Bob Manager', 5000.00);
INSERT INTO users (username, email, full_name, account_balance) VALUES ('alice_dev', 'alice@corp.com', 'Alice Developer', 3000.00);

INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Engineering', 2, 500000.00);
INSERT INTO departments (dept_name, manager_id, budget) VALUES ('Marketing', 1, 250000.00);

INSERT INTO projects (project_name, dept_id, status) VALUES ('Cloud Migration', 1, 'active');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Brand Refresh', 2, 'active');

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 5, 3);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Database Export', 'Export legacy data', 4, 3);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Logo Design', 'Create vector assets', 3, 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Looks good, proceed');

INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 3, 80.00);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (2, 3, 20.00);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN difficulty_score NUMERIC(3, 1);
ALTER TABLE project_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(18, 2);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE tasks ADD COLUMN subtasks_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN roadmap_url TEXT;
ALTER TABLE tasks ADD COLUMN audit_log TEXT;
ALTER TABLE users ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN risks TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(50);