DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employees TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT ON project_members TO worker_role;
GRANT SELECT, UPDATE(task_name, priority) ON project_tasks TO worker_role;

GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Chicago', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 98000);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 50000, 'Active');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (1, 1, 'Setup VPC', 1, '2023-02-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (2, 1, 'Configure Load Balancer', 2, '2023-03-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (3, 1, 'Database Migration', 1, '2023-04-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (4, 1, 'App Deployment', 3, '2023-05-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (5, 1, 'QA Testing', 2, '2023-06-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (6, 1, 'Security Audit', 1, '2023-07-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (7, 1, 'User Training', 3, '2023-08-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (8, 1, 'Documentation', 4, '2023-09-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (9, 1, 'Performance Tuning', 2, '2023-10-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (10, 1, 'Final Review', 1, '2023-11-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (11, 1, 'Backups', 2, '2023-12-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (12, 1, 'Cleanup', 5, '2023-12-30', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (13, 1, 'Report Generation', 3, '2023-12-31', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (14, 1, 'Client Meeting', 2, '2024-01-05', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (15, 1, 'Post-Migration Support', 1, '2024-02-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (16, 1, 'System Monitoring', 3, '2024-02-15', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (17, 1, 'Bug Tracking', 2, '2024-03-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (18, 1, 'Feature Enhancement', 4, '2024-04-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (19, 1, 'API Integration', 2, '2024-05-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (20, 1, 'Data Validation', 1, '2024-06-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (21, 1, 'Compliance Check', 1, '2024-07-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (22, 1, 'Version Upgrade', 3, '2024-08-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (23, 1, 'License Management', 4, '2024-09-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (24, 1, 'Cost Analysis', 2, '2024-10-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (25, 1, 'Internal Workshop', 5, '2024-11-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (26, 1, 'Team Building', 5, '2024-12-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (27, 1, 'Project Review', 2, '2024-12-31', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (28, 1, 'Stakeholder Presentation', 1, '2025-01-15', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (29, 1, 'Resource Planning', 3, '2025-02-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (30, 1, 'Next Phase Scoping', 2, '2025-03-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (31, 1, 'Inventory Check', 4, '2025-04-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (32, 1, 'Server Maintenance', 2, '2025-05-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (33, 1, 'Network Update', 3, '2025-06-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (34, 1, 'Audit Log Review', 1, '2025-07-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (35, 1, 'Security Patching', 1, '2025-08-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (36, 1, 'Access Management', 2, '2025-09-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (37, 1, 'External Link Check', 4, '2025-10-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (38, 1, 'User Manual Update', 3, '2025-11-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (39, 1, 'API Documentation', 3, '2025-12-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (40, 1, 'End of Year Report', 2, '2025-12-31', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (41, 1, 'Hardware Refresh', 4, '2026-01-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (42, 1, 'OS Update', 2, '2026-02-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (43, 1, 'VM Snapshot', 3, '2026-03-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (44, 1, 'Storage Optimization', 4, '2026-04-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (45, 1, 'Cloud Cost Analysis', 2, '2026-05-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (46, 1, 'Traffic Analysis', 3, '2026-06-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (47, 1, 'Load Test', 2, '2026-07-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (48, 1, 'Scalability Review', 1, '2026-08-01', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (49, 1, 'Resilience Test', 1, '2026-09-01', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, due_date, assigned_to) VALUES (50, 1, 'Disaster Recovery Drill', 1, '2026-10-01', 102);