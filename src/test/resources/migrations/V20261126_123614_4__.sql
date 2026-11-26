DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    department_id INT,
    is_active BOOLEAN,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    budget INT,
    manager_id INT
);
CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    address VARCHAR(255),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    blood_type VARCHAR(5),
    notes TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    total_budget INT,
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INT REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN grade_level INT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, 101, 'ENG01', 'Tech');
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000, 102, 'HR01', 'Admin');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, created_at) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 80000, 1, true, CURRENT_TIMESTAMP);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, is_active, created_at) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-02-15', 75000, 2, true, CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, total_budget, manager_id, client_name) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 200000, 101, 'Global Corp');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, estimated_hours, actual_hours, deadline) VALUES (1, 1, 'Refactor DB', 101, 'In Progress', 40, 10, '2023-06-01 17:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (1, 1, 101, 'Starting refactoring process.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 101, 'Lead Developer', '2023-01-05');