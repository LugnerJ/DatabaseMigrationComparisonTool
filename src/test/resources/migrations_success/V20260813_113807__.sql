DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INT REFERENCES departments(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date DATE
);
CREATE TABLE task_logs (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id),
    project_id INT REFERENCES projects(id),
    role_description TEXT,
    PRIMARY KEY (employee_id, project_id)
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_logs TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO developer_role;
INSERT INTO departments (name, budget, manager_id) VALUES ('Engineering', 500000.00, 1);
INSERT INTO departments (name, budget, manager_id) VALUES ('Human Resources', 150000.00, 2);
INSERT INTO departments (name, budget, manager_id) VALUES ('Marketing', 250000.00, 3);
INSERT INTO departments (name, budget, manager_id) VALUES ('Sales', 300000.00, 4);
INSERT INTO departments (name, budget, manager_id) VALUES ('R&D', 750000.00, 5);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2019-03-22', 72000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 3, '2021-06-10', 68000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', 1, '2022-02-01', 92000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 5, '2018-11-12', 95000);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Recruitment Portal', '2023-02-01', '2023-08-01', 'Planning', 2);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Brand Refresh', '2023-03-01', '2023-09-01', 'Active', 3);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('New Market Entry', '2023-04-01', '2024-04-01', 'Planning', 4);
INSERT INTO projects (title, start_date, end_date, status, department_id) VALUES ('Ai Research', '2023-05-01', '2025-05-01', 'Active', 5);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN assigned_to_id INT REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE tasks ADD COLUMN difficulty_score INT;
CREATE TABLE client_feedback (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    rating INT,
    comments TEXT
);
CREATE TABLE office_assets (
    id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    assigned_employee_id INT REFERENCES employees(id),
    purchase_date DATE,
    value INT
);
CREATE TABLE system_access_logs (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    access_time TIMESTAMP,
    ip_address VARCHAR(45)
);
CREATE TABLE salary_history (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    old_salary INT,
    new_salary INT,
    change_date DATE
);
CREATE TABLE training_records (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    course_name VARCHAR(255),
    completion_date DATE,
    certificate_id VARCHAR(100)
);