DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    manager_id INT,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2)
);

CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    address_line1 VARCHAR(200),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(20),
    priority_level INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(250),
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 82000.00);
INSERT INTO departments (department_id, department_name, manager_id, location_code, budget_allocation) VALUES (10, 'Engineering', 1, 'NYC', 500000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, priority_level) VALUES (101, 'Cloud Migration', '2023-01-01', '2023-12-31', 10, 'Active', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1001, 101, 'Setup VPC', 1, '2023-02-01', 40.0, 35.5);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (5001, 1001, 2, 'VPC configuration seems correct.');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (9001, 101, 1, 'Lead Architect', '2023-01-02');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;