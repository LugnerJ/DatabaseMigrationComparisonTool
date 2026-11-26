DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_updated TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER,
    owner_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    details TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_start DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON departments, employees TO developer_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 80000, 'Software Developer');
INSERT INTO projects (project_id, project_name, start_date, status, owner_id) VALUES (500, 'Cloud Migration', '2023-01-01', 'Active', 101);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9001, 500, 'Setup VPC', 102, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9002, 500, 'Database Schema', 102, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9003, 500, 'Load Balancer', 102, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9004, 500, 'Route 53 Config', 102, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9005, 500, 'IAM Policies', 102, 2);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (1, 500, 102, 'Developer', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (2, 500, 101, 'Architect', 50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN hire_reason VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'HR', 'London', 150000, 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (201, 'Charlie', 'Brown', 'charlie@company.com', 3, 70000, 'HR Manager');
INSERT INTO projects (project_id, project_name, start_date, status, owner_id) VALUES (501, 'Office Relocation', '2023-06-01', 'Planned', 201);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9010, 501, 'Sign Lease', 201, 1);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (3, 501, 201, 'Project Lead', 100);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 500 AND end_date < CURRENT_DATE;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 9001;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 9002;
UPDATE project_assignments SET role_description = 'Senior Developer' WHERE assignment_id = 1;
UPDATE employees SET job_title = 'Senior Software Engineer' WHERE emp_id = 102;
UPDATE departments SET budget = 600000 WHERE dept_id = 1;
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9006, 500, 'Audit Logs', 102, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9007, 500, 'Performance Tuning', 101, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9008, 500, 'Unit Tests', 102, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9009, 500, 'Documentation', 102, 4);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9011, 501, 'Notify Employees', 201, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9012, 501, 'Furniture Move', 201, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9013, 501, 'Network Setup', 102, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9014, 501, 'Security Install', 102, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9015, 501, 'Cleaning', 201, 4);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9016, 501, 'Signage', 201, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9017, 501, 'Final Walkthrough', 201, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9018, 501, 'Launch Party', 201, 5);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 201;
UPDATE employees SET office_address = '123 Tech Way' WHERE dept_id = 1;
UPDATE employees SET office_address = '456 HR Ave' WHERE dept_id = 3;
UPDATE projects SET project_manager_notes = 'High priority infra' WHERE project_id = 500;
UPDATE projects SET project_manager_notes = 'Office logistics' WHERE project_id = 501;
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (301, 'Diana', 'Prince', 'diana@company.com', 2, 85000, 'Marketing Manager');
INSERT INTO projects (project_id, project_name, start_date, status, owner_id) VALUES (502, 'New Campaign', '2023-09-01', 'Active', 301);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, allocation_percentage) VALUES (4, 502, 301, 'Manager', 100);
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9020, 502, 'Design Banners', 301, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9021, 502, 'Social Media Post', 301, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9022, 502, 'Email Blast', 301, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9023, 502, 'Client Meeting', 301, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9024, 502, 'Budget Review', 301, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9025, 502, 'Report Export', 301, 4);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9026, 502, 'Strategy Sync', 301, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9027, 502, 'Resource Allocation', 301, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9028, 502, 'Feedback loop', 301, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9029, 502, 'Closing Event', 301, 5);
UPDATE employees SET hire_reason = 'Replacement' WHERE emp_id = 301;
UPDATE employees SET hire_reason = 'Growth' WHERE emp_id = 101;
UPDATE employees SET hire_reason = 'Growth' WHERE emp_id = 102;
UPDATE employees SET hire_reason = 'Replacement' WHERE emp_id = 201;
UPDATE projects SET version_number = 2 WHERE project_id = 500;
UPDATE project_assignments SET skill_required = 'Cloud' WHERE assignment_id = 1;
UPDATE project_assignments SET skill_required = 'Architecture' WHERE assignment_id = 2;
UPDATE project_assignments SET skill_required = 'General' WHERE assignment_id = 3;
UPDATE project_assignments SET skill_required = 'Management' WHERE assignment_id = 4;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id < 9005;
UPDATE project_tasks SET reviewer_id = 101 WHERE project_id = 500;
UPDATE project_tasks SET reviewer_id = 201 WHERE project_id = 501;
UPDATE project_tasks SET reviewer_id = 301 WHERE project_id = 502;
UPDATE departments SET parent_dept_id = 1 WHERE dept_id = 2;
UPDATE departments SET parent_dept_id = 1 WHERE dept_id = 3;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM developer_user;
GRANT SELECT (emp_id, first_name, last_name, email) ON employees TO developer_user;
GRANT SELECT (project_id, project_name, status) ON projects TO developer_user;
GRANT SELECT (task_id, project_id, task_description, is_completed) ON project_tasks TO developer_user;
GRANT INSERT ON project_tasks TO developer_user;
GRANT UPDATE (is_completed) ON project_tasks TO developer_user;
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority_level) VALUES (9099, 500, 'Cleanup', 102, 1)