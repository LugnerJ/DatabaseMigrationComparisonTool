DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_user;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INT,
    estimated_hours INT,
    assigned_to INT REFERENCES employees(emp_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    allocation_percentage INT
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
INSERT INTO departments (name, location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, location, budget_code) VALUES ('Marketing', 'Building B', 1002);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2021-03-10', 75000);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-01-01', 1, 'In-Progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Setup VPC', 1, 40, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Data Backup', 2, 20, 2);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage) VALUES (1, 2, 'Support', 50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET cost_center = 'CC-100' WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2023-12-31' WHERE task_id = 1;
UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 1;
UPDATE departments SET manager_email = 'boss@company.com' WHERE dept_id = 1;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 1, '2022-06-01', 90000, '555-0103', 'A101');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Bob', 'White', 'bob.white@example.com', 2, '2022-07-01', 80000, '555-0104', 'B202');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 1, '2023-02-01', 82000, '555-0105', 'A102');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Diana', 'Blue', 'diana.blue@example.com', 2, '2023-03-01', 78000, '555-0106', 'B203');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Edward', 'Black', 'edward.black@example.com', 1, '2023-04-01', 95000, '555-0107', 'A103');
INSERT INTO projects (title, description, start_date, manager_id, status, cost_center, priority_level) VALUES ('Security Audit', 'Reviewing system security', '2023-05-01', 3, 'Planned', 'CC-200', 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, due_date, is_completed) VALUES (2, 'Scan Ports', 1, 10, 3, '2023-06-01', FALSE);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to, due_date, is_completed) VALUES (2, 'Update Policies', 2, 30, 5, '2023-06-15', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage, start_date) VALUES (2, 3, 'Lead', 100, '2023-05-01');
INSERT INTO project_assignments (project_id, emp_id, role_name, allocation_percentage, start_date) VALUES (2, 5, 'Analyst', 80, '2023-05-01');
INSERT INTO departments (name, location, budget_code, manager_email, internal_code) VALUES ('HR', 'Building C', 1003, 'hr@company.com', 'HR-01');
INSERT INTO departments (name, location, budget_code, manager_email, internal_code) VALUES ('Sales', 'Building D', 1004, 'sales@company.com', 'SL-01');
INSERT INTO departments (name, location, budget_code, manager_email, internal_code) VALUES ('IT', 'Building E', 1005, 'it@company.com', 'IT-01');
INSERT INTO departments (name, location, budget_code, manager_email, internal_code) VALUES ('Finance', 'Building F', 1006, 'finance@company.com', 'FN-01');
INSERT INTO departments (name, location, budget_code, manager_email, internal_code) VALUES ('Ops', 'Building G', 1007, 'ops@company.com', 'OP-01');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Frank', 'Red', 'frank.red@example.com', 3, '2023-05-01', 65000, '555-0108', 'C301');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Grace', 'Yellow', 'grace.yellow@example.com', 4, '2023-06-01', 70000, '555-0109', 'D401');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Henry', 'Purple', 'henry.purple@example.com', 5, '2023-07-01', 85000, '555-0110', 'E501');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Ivy', 'Orange', 'ivy.orange@example.com', 6, '2023-08-01', 90000, '555-0111', 'F601');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, phone_number, office_room) VALUES ('Jack', 'Grey', 'jack.grey@example.com', 7, '2023-09-01', 75000, '555-0112', 'G701');