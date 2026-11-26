DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS admin_user;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    manager_id INT,
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    department_id INT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(100),
    joined_at DATE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    assigned_to INT,
    priority INT,
    deadline TIMESTAMP
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2022-07-10', 82000.00);
INSERT INTO departments (department_id, dept_name, manager_id, office_location) VALUES (10, 'Engineering', 1, 'Building A');
INSERT INTO departments (department_id, dept_name, manager_id, office_location) VALUES (20, 'Marketing', 2, 'Building B');
INSERT INTO projects (project_id, project_name, department_id, budget, status) VALUES (101, 'Data Migration', 10, 50000.00, 'In Progress');
INSERT INTO projects (project_id, project_name, department_id, budget, status) VALUES (102, 'Cloud Transition', 10, 120000.00, 'Planning');
INSERT INTO projects (project_id, project_name, department_id, budget, status) VALUES (103, 'Brand Refresh', 20, 30000.00, 'Active');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (1, 101, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (2, 101, 3, 'Developer', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (3, 102, 2, 'Analyst', '2023-02-10');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (1, 101, 'Setup DB', 1, 1, '2024-01-01 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (2, 101, 'Schema Creation', 3, 2, '2024-01-05 12:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, deadline) VALUES (3, 102, 'Risk Analysis', 2, 1, '2024-02-01 17:00:00');
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON departments TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_members TO report_user;
GRANT SELECT ON project_tasks TO report_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_members TO admin_user;
GRANT ALL PRIVILEGES ON project_tasks TO admin_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE departments ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_partner VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE departments SET is_remote_friendly = TRUE WHERE department_id = 10;
UPDATE departments SET is_remote_friendly = FALSE WHERE department_id = 20;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 101;
UPDATE projects SET risk_level = 'High' WHERE project_id = 102;
UPDATE project_tasks SET is_blocked = FALSE WHERE task_id = 1;
UPDATE project_tasks SET is_blocked = TRUE, blocker_reason = 'Pending approval' WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 3;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'David', 'Miller', 'david@company.com', '2023-01-01', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Eve', 'Davis', 'eve@company.com', '2023-02-01', 88000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (6, 'Frank', 'Wilson', 'frank@company.com', '2023-03-01', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (7, 'Grace', 'Moore', 'grace@company.com', '2023-04-01', 77000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (8, 'Hank', 'Taylor', 'hank@company.com', '2023-05-01', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (9, 'Ivy', 'Anderson', 'ivy@company.com', '2023-06-01', 99000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (10, 'Jack', 'Thomas', 'jack@company.com', '2023-07-01', 72000.00)