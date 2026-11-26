DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);
CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    salary NUMERIC(15, 2),
    position_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_teams (
    team_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    team_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
INSERT INTO departments (department_id, department_name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (department_id, department_name, location) VALUES (2, 'Marketing', 'San Francisco');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2023-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2023-02-20');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (101, 'Data Migration', '2024-01-01', '2024-12-31', 50000.00, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1001, 101, 'Initial Schema Design', 1, '2024-03-01');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at) VALUES (5001, 1001, 'Design looks good.', '2024-02-15 10:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 101, 1, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employee_details ADD COLUMN performance_rating INT;
ALTER TABLE task_comments ADD COLUMN author_id INT;
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE project_teams ADD COLUMN team_lead_id INT;
ALTER TABLE project_teams ADD COLUMN meeting_day VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN access_level INT;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET priority_level = 1, region = 'US-East' WHERE project_id = 101;
UPDATE departments SET budget_cap = 1000000.00 WHERE department_id = 1;
UPDATE employee_details SET bonus_percentage = 10.50 WHERE detail_id = 1;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, phone_number, active_status) VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', '2023-05-10', '555-0102', TRUE);
INSERT INTO departments (department_id, department_name, location, budget_cap) VALUES (3, 'HR', 'Chicago', 250000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, priority_level, region) VALUES (102, 'Brand Refresh', '2024-06-01', '2024-09-01', 75000.00, 'Planned', 2, 'Global');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1002, 102, 'Logo Design', 2, '2024-07-01');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at, author_id) VALUES (5002, 1002, 'Need feedback on colors.', '2024-06-15 14:30:00', 2);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated) VALUES (2, 102, 2, 'Designer', 120.50);
INSERT INTO employee_details (detail_id, employee_id, department_id, salary, position_title, bonus_percentage, performance_rating) VALUES (2, 2, 2, 85000.00, 'Senior Designer', 5.00, 5);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, phone_number, active_status) VALUES (4, 'Bob', 'White', 'bob.white@example.com', '2023-08-12', '555-0103', TRUE);
INSERT INTO departments (department_id, department_name, location, budget_cap) VALUES (4, 'Finance', 'Boston', 600000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, priority_level, region) VALUES (103, 'Audit 2024', '2024-01-01', '2024-03-31', 30000.00, 'Completed', 3, 'US-North');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1003, 103, 'Financial Reporting', 4, '2024-03-15');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at, author_id, importance_score) VALUES (5003, 1003, 'Reporting complete.', '2024-03-20 09:00:00', 4, 10);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated, access_level) VALUES (3, 103, 4, 'Auditor', 200.00, 1);
INSERT INTO employee_details (detail_id, employee_id, department_id, salary, position_title, bonus_percentage, performance_rating) VALUES (3, 4, 4, 95000.00, 'Financial Analyst', 8.00, 4);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, phone_number, active_status) VALUES (5, 'Charlie', 'Green', 'charlie.green@example.com', '2023-11-05', '555-0104', TRUE);
INSERT INTO departments (department_id, department_name, location, budget_cap) VALUES (5, 'Operations', 'Austin', 400000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, priority_level, region) VALUES (104, 'System Cleanup', '2024-04-01', '2024-05-01', 10000.00, 'Active', 2, 'US-South');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1004, 104, 'Cache Purge', 5, '2024-04-15');
INSERT INTO task_comments (comment_id, task_id, comment_text, created_at, author_id, importance_score) VALUES (5004, 1004, 'Maintenance running.', '2024-04-10 11:00:00', 5, 5);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, hours_allocated, access_level) VALUES (4, 104, 5, 'SysAdmin', 40.00, 2);
INSERT INTO employee_details (detail_id, employee_id, department_id, salary, position_title, bonus_percentage, performance_rating) VALUES (4, 5, 1, 92000.00, 'Infrastructure Engineer', 7.00, 5);