DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS project_manager;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    dept_id INTEGER REFERENCES departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES users_system(user_id),
    status VARCHAR(20),
    estimated_cost INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_assigned VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_system(user_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE ROLE admin_role;
CREATE ROLE project_manager;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT admin_role TO alice_user;
GRANT project_manager TO bob_user;
GRANT SELECT, INSERT, UPDATE ON departments TO admin_role;
GRANT SELECT, INSERT, UPDATE ON users_system TO admin_role;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO admin_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_role;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Design', 'Building B', 250000);
INSERT INTO users_system (username, email, full_name, dept_id) VALUES ('alice', 'alice@corp.com', 'Alice Admin', 1);
INSERT INTO users_system (username, email, full_name, dept_id) VALUES ('bob', 'bob@corp.com', 'Bob Manager', 1);
INSERT INTO projects (project_name, start_date, end_date, lead_user_id, status, estimated_cost) VALUES ('Database Upgrade', '2024-01-01', '2024-12-31', 1, 'In Progress', 100000);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Schema Migration', 1, 2, '2024-06-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Data Validation', 2, 2, '2024-07-01 12:00:00');
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
UPDATE users_system SET phone_number = '123-456-7890' WHERE username = 'alice';
UPDATE users_system SET phone_number = '098-765-4321' WHERE username = 'bob';
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Final Review', 3, 1, '2024-12-01 17:00:00', 'Verify data integrity');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Backup', 1, 2, '2024-01-05 09:00:00', 'Full database backup');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Optimize', 2, 2, '2024-03-01 10:00:00', 'Run VACUUM ANALYZE');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Clean logs', 4, 1, '2024-11-01 14:00:00', 'Remove old logs');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Documentation', 5, 2, '2024-12-15 09:00:00', 'Update Wiki');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Testing', 1, 2, '2024-05-01 09:00:00', 'Unit testing phase');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Deployment', 1, 1, '2024-12-20 18:00:00', 'Prod rollout');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Monitoring', 2, 2, '2024-12-30 23:59:59', 'Setup alerts');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Reporting', 3, 1, '2025-01-05 09:00:00', 'Generate final report');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Feedback', 4, 2, '2025-01-10 09:00:00', 'Collect stakeholder feedback');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline, description) VALUES (1, 'Archive', 5, 1, '2025-01-15 09:00:00', 'Move to cold storage');
UPDATE projects SET status = 'Completed' WHERE project_name = 'Database Upgrade';
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Finance', 'Building C', 1000000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('HR', 'Building C', 150000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 750000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Marketing', 'Building D', 300000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Support', 'Building E', 200000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Research', 'Building F', 1200000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Legal', 'Building F', 400000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('IT', 'Building G', 900000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Logistics', 'Building H', 350000);
INSERT INTO departments (dept_name, office_location, budget_allocation) VALUES ('Operations', 'Building I', 600000)