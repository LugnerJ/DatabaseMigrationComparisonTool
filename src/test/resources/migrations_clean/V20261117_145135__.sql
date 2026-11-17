DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    priority_score INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assignment VARCHAR(50),
    joined_date DATE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200),
    details TEXT,
    status VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_on TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    resource_type VARCHAR(50),
    allocated_amount NUMERIC(15, 2),
    notes TEXT
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_role;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO users VALUES (101, 'alice_admin', 'Alice Administrator', 1, 'alice@company.com', TRUE, 10, CURRENT_TIMESTAMP);
INSERT INTO users VALUES (102, 'bob_dev', 'Bob Developer', 1, 'bob@company.com', TRUE, 5, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1001, 'Core Migration', 'Database migration project', 101, '2023-01-01', '2024-01-01', 9);
INSERT INTO project_members VALUES (1, 1001, 102, 'Lead Developer', '2023-01-05');
INSERT INTO tasks VALUES (5001, 1001, 102, 'Setup Tables', 'Define schema for new tables', 'In Progress', '2023-02-01 17:00:00', 40.0);
INSERT INTO task_comments VALUES (1, 5001, 101, 'Ensure all constraints are valid.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1001, 'Hardware', 5000.00, 'Server upgrades');
ALTER TABLE users ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE project_assignments ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;