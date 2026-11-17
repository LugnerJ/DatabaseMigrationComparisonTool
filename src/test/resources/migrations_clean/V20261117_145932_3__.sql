DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    address_line1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_manager;
GRANT SELECT ON departments TO project_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 2);
INSERT INTO projects (project_id, project_name, start_date, status) VALUES (1, 'Cloud Migration', '2023-01-01', 'active');
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (1, 1, 'Analyze Infrastructure', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (2, 1, 'Database Design', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (3, 1, 'Security Review', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (4, 1, 'Write Documentation', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (5, 1, 'User Training', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (6, 1, 'QA Testing', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (7, 1, 'Deploy App', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (8, 1, 'Monitor Logs', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (9, 1, 'Client Feedback', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (10, 1, 'Final Cleanup', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (11, 1, 'Version Release', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (12, 1, 'Patching', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (13, 1, 'Optimization', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (14, 1, 'Backup Strategy', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (15, 1, 'Access Management', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (16, 1, 'Cost Analysis', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (17, 1, 'Vendor Sync', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (18, 1, 'Hardware Setup', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (19, 1, 'Network Config', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (20, 1, 'Data Migration', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (21, 1, 'Audit Logs', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (22, 1, 'Disaster Recovery', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (23, 1, 'Compliance Check', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (24, 1, 'Team Workshop', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (25, 1, 'Release Note', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (26, 1, 'License Review', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (27, 1, 'End User Support', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (28, 1, 'Project Closure', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (29, 1, 'Budget Report', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (30, 1, 'Final Presentation', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (31, 1, 'Post Mortem', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (32, 1, 'Sign off', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (33, 1, 'Archive Files', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (34, 1, 'Handover', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (35, 1, 'Retrospective', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (36, 1, 'Cleanup', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (37, 1, 'Documentation', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (38, 1, 'Refactoring', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (39, 1, 'Build Script', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (40, 1, 'CI Setup', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (41, 1, 'Pipeline', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (42, 1, 'Unit Tests', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (43, 1, 'Integration', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (44, 1, 'Code Review', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (45, 1, 'Formatting', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (46, 1, 'Linting', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (47, 1, 'Dependencies', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (48, 1, 'Build', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (49, 1, 'Verify', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (50, 1, 'Package', 2)