DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporter_role;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_metadata TEXT
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(50),
    office_location VARCHAR(200)
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    hired_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    description TEXT
);
ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON users, departments, projects TO reporter_role;
INSERT INTO users (username, email, user_metadata) VALUES ('admin_sys', 'admin@corp.internal', 'System Administrator');
INSERT INTO departments (dept_name, budget_code, office_location) VALUES ('Engineering', 'ENG-001', 'Building A');
INSERT INTO departments (dept_name, budget_code, office_location) VALUES ('Operations', 'OPS-001', 'Building B');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'IN_PROGRESS');
INSERT INTO projects (project_name, status) VALUES ('Infrastructure Update', 'PLANNED');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Initialize Database', 1, 'Setup tables and permissions');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Migrate Data', 2, 'Perform the data transfer');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Update Servers', 3, 'Patching all internal servers');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Audit Security', 1, 'Review user permissions');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Verify Backup', 2, 'Ensure valid backups exist');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Cleanup Logs', 4, 'Clear old log files');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Optimize Queries', 3, 'Analyze execution plans');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Documentation', 5, 'Update internal wiki');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Final Review', 1, 'Review with stakeholders');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Close Tasks', 5, 'Archive completed items');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Restart Services', 2, 'Cycle background processes');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Prepare Report', 3, 'Summary of migration');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Deploy Changes', 1, 'Production deployment');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Monitor Metrics', 2, 'Check performance spikes');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'User Training', 4, 'Training session');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Feedback Collection', 3, 'Get user feedback');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Capacity Planning', 2, 'Scale environment');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'Network Review', 1, 'Check latency');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (1, 'Archive Old Data', 4, 'Compliance storage');
INSERT INTO project_tasks (project_id, title, priority, description) VALUES (2, 'System Optimization', 3, 'Tuning parameters');