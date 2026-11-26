DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    job_role VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (1, 'Engineering', 500000.00, 'US-NY');
INSERT INTO departments (dept_id, dept_name, budget, location_code) VALUES (2, 'Design', 250000.00, 'US-CA');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_role) VALUES (101, 'Alice', 'Smith', 'alice@example.com', 95000, 1, '2020-01-15', 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_role) VALUES (102, 'Bob', 'Jones', 'bob@example.com', 80000, 1, '2021-03-22', 'Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level, estimated_hours) VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In-Progress', 101, 1, 1200);
INSERT INTO project_members (member_id, project_id, emp_id, role_description, assignment_date) VALUES (5001, 1001, 102, 'Lead Backend Engineer', '2023-01-05');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes) VALUES (9001, 1001, 'Database Schema Refactor', 102, '2023-06-01', 8, 'Focus on indexing');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes) VALUES (9002, 1001, 'API Documentation', 102, '2023-07-01', 3, 'Use Swagger');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes) VALUES (9003, 1001, 'Unit Test Suite', 102, '2023-08-01', 5, 'Aim for 90% coverage');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes) VALUES (9004, 1001, 'Frontend Integration', 102, '2023-09-01', 7, 'Connect to Auth Service');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes) VALUES (9005, 1001, 'Security Review', 101, '2023-10-01', 9, 'Check OWASP top 10');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes) VALUES (9006, 1001, 'Load Testing', 102, '2023-11-01', 6, 'Benchmark against production');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 1001;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE complexity_score > 7;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE project_tasks SET priority_label = 'LOW' WHERE complexity_score < 4;
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code) VALUES (3, 'HR', 100000.00, 'US-NY', 'HR-01');
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code) VALUES (4, 'Sales', 300000.00, 'US-TX', 'SLS-01');
INSERT INTO departments (dept_id, dept_name, budget, location_code, internal_code) VALUES (5, 'Marketing', 200000.00, 'US-CA', 'MKT-01');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_role, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 75000, 3, '2022-01-01', 'HR Lead', '555-0103');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_role, phone_number) VALUES (104, 'Dana', 'White', 'dana@example.com', 120000, 4, '2021-06-15', 'Sales Director', '555-0104');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_role, phone_number) VALUES (105, 'Eve', 'Black', 'eve@example.com', 85000, 5, '2022-09-10', 'Marketing Manager', '555-0105');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level, estimated_hours, budget_estimate) VALUES (1002, 'Onboarding Portal', '2023-05-01', '2023-11-01', 'Planned', 103, 2, 400, 50000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level, estimated_hours, budget_estimate) VALUES (1003, 'Q3 Campaign', '2023-07-01', '2023-09-30', 'Active', 105, 3, 200, 30000.00);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9007, 1002, 'Interview Scheduling Module', 103, '2023-08-15', 5, 'Check availability', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9008, 1002, 'Onboarding Email Templates', 103, '2023-09-01', 2, 'Use template engine', 'LOW');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9009, 1003, 'Social Media Blast', 105, '2023-07-15', 4, 'Targeted ads', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9010, 1003, 'Content Creation', 105, '2023-08-01', 9, 'Video production', 'HIGH');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9011, 1003, 'Analytics Tracking', 105, '2023-09-15', 6, 'Google Analytics', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9012, 1001, 'Backup Strategy', 101, '2023-12-01', 7, 'Implement offsite', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9013, 1001, 'Performance Monitoring', 102, '2023-12-15', 8, 'Latency check', 'HIGH');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9014, 1002, 'Document Storage Config', 103, '2023-10-01', 4, 'Secure access', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9015, 1002, 'User Permissions Setup', 103, '2023-10-15', 5, 'RBAC design', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9016, 1003, 'Influencer Outreach', 105, '2023-09-01', 3, 'Email campaign', 'LOW');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9017, 1001, 'Cloud Cost Audit', 101, '2023-12-20', 6, 'Reduce idle resources', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9018, 1002, 'Audit Logging', 103, '2023-10-20', 7, 'All user actions', 'MEDIUM');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9019, 1003, 'Budget Adjustment', 105, '2023-09-20', 2, 'Optimize spend', 'LOW');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, complexity_score, notes, priority_label) VALUES (9020, 1001, 'Final UAT', 101, '2023-12-25', 9, 'Release candidate', 'HIGH');