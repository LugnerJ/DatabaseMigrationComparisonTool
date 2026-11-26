DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    assigned_employee_id INT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_assigned VARCHAR(100),
    assignment_date TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Design', 'San Francisco', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 72000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', '2019-07-10', 95000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (102, 'UI Overhaul', '2023-06-01', '2024-06-01', 'Planning', 3);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_employee_id) VALUES (1, 101, 'Setup VPC', 1, 40, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_employee_id) VALUES (2, 101, 'Database Migration', 2, 80, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_employee_id) VALUES (3, 102, 'Wireframes', 1, 20, 3);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assignment_date) VALUES (1, 101, 1, 'Lead', '2023-01-02 09:00:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assignment_date) VALUES (2, 101, 2, 'Developer', '2023-01-02 09:30:00');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assignment_date) VALUES (3, 102, 3, 'Designer', '2023-06-02 10:00:00');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN weekly_hours INT;
UPDATE employees SET phone_number = '555-0101', city = 'New York', country = 'USA' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', city = 'New York', country = 'USA' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', city = 'San Francisco', country = 'USA' WHERE employee_id = 3;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DSN-01' WHERE department_id = 2;
UPDATE projects SET project_description = 'Migration to AWS environment' WHERE project_id = 101;
UPDATE projects SET project_description = 'Revamp company website' WHERE project_id = 102;
UPDATE project_tasks SET due_date = '2023-02-01' WHERE task_id = 1;
UPDATE project_tasks SET due_date = '2023-03-01' WHERE task_id = 2;
UPDATE project_tasks SET due_date = '2023-07-01' WHERE task_id = 3;
UPDATE project_assignments SET weekly_hours = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET weekly_hours = 20 WHERE assignment_id = 2;
UPDATE project_assignments SET weekly_hours = 30 WHERE assignment_id = 3;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, phone_number, city, country) VALUES (4, 'David', 'Wilson', 'david@example.com', '2022-05-20', 68000.00, 1, '555-0104', 'Chicago', 'USA');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, phone_number, city, country) VALUES (5, 'Eva', 'Green', 'eva@example.com', '2021-11-12', 75000.00, 2, '555-0105', 'Austin', 'USA');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_employee_id, due_date) VALUES (4, 101, 'Testing', 3, 50, 4, '2023-04-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours, assigned_employee_id, due_date) VALUES (5, 102, 'Asset Creation', 2, 60, 5, '2023-08-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assignment_date, weekly_hours) VALUES (4, 101, 4, 'QA', '2023-02-15 08:00:00', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_assigned, assignment_date, weekly_hours) VALUES (5, 102, 5, 'Designer', '2023-06-15 09:00:00', 25);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_assignments ADD COLUMN review_notes TEXT;
UPDATE employees SET birth_date = '1990-05-12' WHERE employee_id = 1;
UPDATE employees SET birth_date = '1992-08-20' WHERE employee_id = 2;
UPDATE employees SET birth_date = '1988-11-03' WHERE employee_id = 3;
UPDATE employees SET birth_date = '1995-02-14' WHERE employee_id = 4;
UPDATE employees SET birth_date = '1993-09-30' WHERE employee_id = 5;
UPDATE projects SET priority_level = 1 WHERE project_id = 101;
UPDATE projects SET priority_level = 2 WHERE project_id = 102;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET complexity_score = 3 WHERE task_id = 3;
UPDATE project_tasks SET complexity_score = 4 WHERE task_id = 4;
UPDATE project_tasks SET complexity_score = 6 WHERE task_id = 5;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, birth_date) VALUES (6, 'Frank', 'Wright', 'frank@example.com', '2023-01-10', 90000.00, 1, '1985-04-20');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, birth_date) VALUES (7, 'Grace', 'Hopper', 'grace@example.com', '2023-02-15', 120000.00, 1, '1980-12-09');
UPDATE departments SET manager_id = 6 WHERE department_id = 1;
UPDATE departments SET manager_id = 3 WHERE department_id = 2;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN status_update TEXT;
UPDATE projects SET budget_total = 100000.00 WHERE project_id = 101;
UPDATE projects SET budget_total = 50000.00 WHERE project_id = 102;
UPDATE project_tasks SET tags = 'aws,vpc,network' WHERE task_id = 1;
UPDATE project_tasks SET tags = 'db,migration,sql' WHERE task_id = 2;
UPDATE project_tasks SET tags = 'ux,design' WHERE task_id = 3;
UPDATE project_tasks SET tags = 'qa,testing' WHERE task_id = 4;
UPDATE project_tasks SET tags = 'assets,graphics' WHERE task_id = 5;
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
UPDATE departments SET established_date = '2010-01-01' WHERE department_id = 1;
UPDATE departments SET established_date = '2015-06-01' WHERE department_id = 2;
UPDATE projects SET methodology = 'Agile' WHERE project_id = 101;
UPDATE projects SET methodology = 'Waterfall' WHERE project_id = 102;
UPDATE project_tasks SET dependencies = 'none' WHERE task_id = 1;
UPDATE project_tasks SET dependencies = '1' WHERE task_id = 2;
UPDATE project_tasks SET dependencies = 'none' WHERE task_id = 3;
UPDATE project_tasks SET dependencies = '2' WHERE task_id = 4;
UPDATE project_tasks SET dependencies = '3' WHERE task_id = 5;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 2;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 3;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 4;
UPDATE project_assignments SET is_remote = FALSE WHERE assignment_id = 5;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hardware_id VARCHAR(50);
UPDATE employees SET office_building = 'Building A' WHERE department_id = 1;
UPDATE employees SET office_building = 'Building B' WHERE department_id = 2;
UPDATE departments SET floor_number = 2 WHERE department_id = 1;
UPDATE departments SET floor_number = 3 WHERE department_id = 2;
UPDATE projects SET client_name = 'CloudCorp' WHERE project_id = 101;
UPDATE projects SET client_name = 'DesignStudio Inc' WHERE project_id = 102;
UPDATE project_tasks SET milestone_name = 'Infrastructure Ready' WHERE task_id = 1;
UPDATE project_tasks SET milestone_name = 'Data Migrated' WHERE task_id = 2;
UPDATE project_tasks SET milestone_name = 'Prototype' WHERE task_id = 3;
UPDATE project_tasks SET milestone_name = 'Verified' WHERE task_id = 4;
UPDATE project_tasks SET milestone_name = 'Visuals Done' WHERE task_id = 5;
UPDATE project_assignments SET hardware_id = 'HW-001' WHERE assignment_id = 1;
UPDATE project_assignments SET hardware_id = 'HW-002' WHERE assignment_id = 2;
UPDATE project_assignments SET hardware_id = 'HW-003' WHERE assignment_id = 3;
UPDATE project_assignments SET hardware_id = 'HW-004' WHERE assignment_id = 4;
UPDATE project_assignments SET hardware_id = 'HW-005' WHERE assignment_id = 5