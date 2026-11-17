DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;

GRANT SELECT ON departments TO migration_user;
GRANT SELECT ON employees TO migration_user;
GRANT SELECT ON projects TO migration_user;
GRANT SELECT ON project_members TO migration_user;
GRANT SELECT ON project_tasks TO migration_user;

INSERT INTO departments (dept_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 2, 85000);
INSERT INTO projects (proj_id, proj_name, manager_id, status) VALUES (501, 'Alpha', 101, 'In-Progress');
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Setup DB', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Market Analysis', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'API Design', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Draft Campaign', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Migration Script', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Social Media', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Testing', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Launch', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Documentation', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'User Training', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Final Review', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Report Generation', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Security Audit', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Optimization', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Clean up', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Backup', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Archive', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Patching', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Monitoring', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Syncing', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Support', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Log Check', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Metric Review', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Scale Up', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Scale Down', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Redeploy', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Cleanup Logs', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Sanity Check', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Regression Test', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Integration', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Deployment', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Post Mortem', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Team Sync', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Update Wiki', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Fix Bugs', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Improve UI', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Improve UX', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Refactor', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Code Review', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Merge', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Build', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Release', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Demo', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Feedback', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Closing', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Final Step', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Buffer', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Wait', 3);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Review', 2);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Audit', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Submit', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Check', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Verify', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Approve', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 102, 'Sign off', 1);
INSERT INTO project_tasks (proj_id, assigned_to, title, priority) VALUES (501, 101, 'Complete', 1);