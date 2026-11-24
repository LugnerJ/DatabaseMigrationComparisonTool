DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_auditor;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10,2)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO system_auditor;
GRANT SELECT ON employees TO system_auditor;
GRANT SELECT ON projects TO system_auditor;
GRANT SELECT ON project_tasks TO system_auditor;
GRANT SELECT ON task_comments TO system_auditor;
GRANT SELECT ON project_assignments TO system_auditor;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_extension INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 1001);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'Human Resources', 'Building B', 1002);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (1, 'John', 'Doe', 'j.doe@example.com', 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (2, 'Jane', 'Smith', 'j.smith@example.com', 1, 4);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (10, 'Cloud Migration', '2023-01-01', 1, 'In-Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (100, 10, 'Setup Server', 2, 40.50);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (500, 100, 1, 'Ensure firewall is open');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1000, 10, 2, 'Lead Developer');
UPDATE employees SET phone_extension = 5001 WHERE emp_id = 1;
UPDATE employees SET phone_extension = 5002 WHERE emp_id = 2;
UPDATE projects SET client_reference = 'REF-001' WHERE project_id = 10;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 100;
UPDATE task_comments SET visibility_level = 'Public' WHERE comment_id = 500;
UPDATE project_assignments SET start_date = '2023-01-05' WHERE assignment_id = 1000;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (3, 'Sales', 'Building C', 1003);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (3, 'Alice', 'Brown', 'a.brown@example.com', 3, 3);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (11, 'Market Expansion', '2023-06-01', 1, 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (101, 11, 'Draft Proposal', 3, 20.00);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (501, 101, 3, 'Drafting initial pages');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1001, 11, 3, 'Account Manager');
UPDATE employees SET phone_extension = 6001 WHERE emp_id = 3;
UPDATE projects SET client_reference = 'REF-002' WHERE project_id = 11;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 101;
UPDATE task_comments SET visibility_level = 'Internal' WHERE comment_id = 501;
UPDATE project_assignments SET start_date = '2023-06-10' WHERE assignment_id = 1001;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (4, 'IT Support', 'Building A', 1004);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (4, 'Bob', 'Wilson', 'b.wilson@example.com', 4, 2);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (12, 'Hardware Refresh', '2023-08-01', 1, 'Open');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (102, 12, 'Order Laptops', 4, 15.50);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (502, 102, 4, 'Waiting on procurement');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1002, 12, 4, 'Support Technician');
UPDATE employees SET phone_extension = 7001 WHERE emp_id = 4;
UPDATE projects SET client_reference = 'REF-003' WHERE project_id = 12;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 102;
UPDATE task_comments SET visibility_level = 'Internal' WHERE comment_id = 502;
UPDATE project_assignments SET start_date = '2023-08-05' WHERE assignment_id = 1002;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (5, 'Marketing', 'Building B', 1005);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (5, 'Charlie', 'Davis', 'c.davis@example.com', 5, 3);
INSERT INTO projects (project_id, project_name, start_date, manager_id, status) VALUES (13, 'Social Media Campaign', '2023-09-01', 1, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (103, 13, 'Create Graphics', 5, 30.00);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (503, 103, 5, 'Designs pending approval');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description) VALUES (1003, 13, 5, 'Graphic Designer');
UPDATE employees SET phone_extension = 8001 WHERE emp_id = 5;
UPDATE projects SET client_reference = 'REF-004' WHERE project_id = 13;
UPDATE project_tasks SET priority_score = 9 WHERE task_id = 103;
UPDATE task_comments SET visibility_level = 'Public' WHERE comment_id = 503;
UPDATE project_assignments SET start_date = '2023-09-05' WHERE assignment_id = 1003;