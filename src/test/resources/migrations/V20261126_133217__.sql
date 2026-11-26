DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT,
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT,
    priority_level SMALLINT,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    joined_date DATE,
    work_percentage INT,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_to INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    priority SMALLINT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.johnson@example.com', '2019-11-05', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Alice', 'Williams', 'alice.williams@example.com', '2022-07-10', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Charlie', 'Brown', 'charlie.brown@example.com', '2023-02-01', 55000.00);
INSERT INTO departments (department_id, dept_name, manager_id, location, budget) VALUES (10, 'Engineering', 4, 'Building A', 500000.00);
INSERT INTO departments (department_id, dept_name, manager_id, location, budget) VALUES (20, 'Human Resources', 2, 'Building B', 150000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status, budget_allocated) VALUES (101, 'Cloud Migration', '2024-01-01', '2024-12-31', 10, 1, 'In Progress', 200000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, status, budget_allocated) VALUES (102, 'HR Portal Update', '2024-06-01', '2024-09-01', 20, 2, 'Planning', 50000.00);
INSERT INTO project_members (project_id, employee_id, role, joined_date, work_percentage) VALUES (101, 1, 'Lead Developer', '2024-01-02', 100);
INSERT INTO project_members (project_id, employee_id, role, joined_date, work_percentage) VALUES (101, 3, 'QA Engineer', '2024-01-10', 50);
INSERT INTO project_members (project_id, employee_id, role, joined_date, work_percentage) VALUES (102, 2, 'Project Manager', '2024-06-02', 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, priority) VALUES (101, 'Setup AWS environment', 1, '2024-02-01', 40, 35, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, priority) VALUES (101, 'Write unit tests', 3, '2024-03-15', 20, 15, 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, priority) VALUES (102, 'Draft requirements', 2, '2024-06-15', 10, 5, 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_id INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE departments RENAME TO company_units;
ALTER TABLE staff_directory RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_directory RENAME COLUMN last_name TO family_name;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO planned_effort;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO spent_effort;