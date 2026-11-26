DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER,
    salary_grade INTEGER,
    hire_date DATE,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE employees TO developer_user;
GRANT SELECT, UPDATE ON TABLE project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, priority_level) VALUES (1, 'Migration V1', '2023-01-01', '2023-12-31', 50000.00, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline) VALUES (1001, 1, 101, 'Setup DB schemas', '2023-02-01 09:00:00');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline) VALUES (1002, 1, 102, 'Migration scripts', '2023-03-01 09:00:00');

ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Finance', 'Building C', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Marketing', 'Building D', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 2, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary_grade) VALUES (104, 'Bob', 'White', 'bob.w@corp.com', 3, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, priority_level) VALUES (2, 'AI Pilot', '2023-06-01', '2024-06-01', 250000.00, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline) VALUES (1003, 2, 103, 'Data cleaning', '2023-07-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, deadline) VALUES (1004, 2, 104, 'Model training', '2023-08-01 17:00:00');

UPDATE departments SET budget = budget * 1.10 WHERE dept_id = 1;
UPDATE employees SET salary_grade = salary_grade + 1 WHERE dept_id = 1;
UPDATE projects SET status = 'IN_PROGRESS' WHERE priority_level = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE employees SET status = 'ACTIVE';
UPDATE departments SET sector = 'TECH' WHERE dept_id = 1;
UPDATE departments SET sector = 'ADMIN' WHERE dept_id = 2;
UPDATE projects SET region = 'NORTH' WHERE project_id = 1;
UPDATE projects SET category = 'INTERNAL' WHERE project_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1001;
UPDATE project_tasks SET priority_score = 9 WHERE task_id = 1002;
UPDATE project_tasks SET actual_hours = 35 WHERE task_id = 1001;
UPDATE project_tasks SET actual_hours = 75 WHERE task_id = 1002;
UPDATE projects SET last_updated_by = 'admin_user' WHERE project_id = 1;
UPDATE projects SET last_updated_by = 'admin_user' WHERE project_id = 2;

DELETE FROM project_tasks WHERE task_id = 1003;
DELETE FROM project_tasks WHERE task_id = 1004;
DELETE FROM employees WHERE emp_id = 104;
DELETE FROM projects WHERE project_id = 2;
DELETE FROM departments WHERE dept_id = 4;