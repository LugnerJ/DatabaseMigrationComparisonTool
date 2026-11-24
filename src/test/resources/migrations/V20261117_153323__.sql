DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500) NOT NULL,
    priority_level INTEGER,
    deadline TIMESTAMP,
    status_code VARCHAR(20) DEFAULT 'TODO'
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user;
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Engineering', 'ENG-001', 500000.00);
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Human Resources', 'HR-002', 150000.00);
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Marketing', 'MKT-003', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'a.brown@company.com', '2019-11-05', 70000, 2);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('System Refactor', '2024-02-01', '2024-08-30', 2);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_tasks (project_id, task_name, priority_level, deadline, status_code) VALUES (1, 'Database Schema Setup', 1, '2023-03-01 17:00:00', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, priority_level, deadline, status_code) VALUES (1, 'Load Testing', 2, '2023-06-15 17:00:00', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, priority_level, deadline, status_code) VALUES (2, 'API Documentation', 3, '2024-04-01 17:00:00', 'TODO');
INSERT INTO project_tasks (project_id, task_name, priority_level, deadline, status_code) VALUES (2, 'Frontend Wireframes', 1, '2024-05-15 17:00:00', 'TODO');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
INSERT INTO departments (department_name, location_code, budget_limit, internal_code) VALUES ('Research', 'RES-004', 1000000.00, 'RSCH');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Bob', 'Wilson', 'b.wilson@company.com', '2022-07-10', 95000, 1, '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Charlie', 'Day', 'c.day@company.com', '2023-01-20', 65000, 3, '555-0102');
INSERT INTO projects (project_name, start_date, end_date, manager_id, cost_center) VALUES ('AI Initiative', '2024-01-01', '2025-01-01', 1, 'CC-777');
UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 5 WHERE project_id = 2;
UPDATE employees SET salary = CAST(salary * 1.05 AS INTEGER) WHERE department_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE priority_level = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority_level = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE priority_level = 3;
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'Team Assistant');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 1, 'Principal Researcher');
INSERT INTO project_tasks (project_id, task_name, priority_level, deadline, status_code, assigned_to, estimated_hours) VALUES (3, 'Algorithm Design', 1, '2024-09-01 17:00:00', 'TODO', 1, 100);
INSERT INTO project_tasks (project_id, task_name, priority_level, deadline, status_code, assigned_to, estimated_hours) VALUES (3, 'Dataset Cleaning', 2, '2024-10-01 17:00:00', 'TODO', 2, 80);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'TODO';
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'GEN';
UPDATE departments SET head_of_department = 1 WHERE department_name = 'Engineering';
UPDATE departments SET head_of_department = 3 WHERE department_name = 'Human Resources';
UPDATE departments SET head_of_department = 4 WHERE department_name = 'Marketing';
DELETE FROM project_tasks WHERE status_code = 'CANCELLED';
DELETE FROM projects WHERE end_date < '2022-01-01';
UPDATE projects SET cost_center = 'CC-001' WHERE cost_center IS NULL;
UPDATE employees SET phone_number = '000-000-0000' WHERE phone_number IS NULL;
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Eve', 'Adams', 'e.adams@company.com', '2024-02-01', 75000, 3, '555-0105');
UPDATE employees SET department_id = 2 WHERE last_name = 'Adams';
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 5, 'Junior Developer');
UPDATE project_tasks SET assigned_to = 5 WHERE task_name = 'Frontend Wireframes';
UPDATE project_tasks SET status_code = 'COMPLETED' WHERE task_name = 'Database Schema Setup';
UPDATE project_tasks SET deadline = '2024-12-31 23:59:59' WHERE task_name = 'Algorithm Design';
UPDATE projects SET is_active = FALSE WHERE project_name = 'Migration Alpha';
UPDATE employees SET active_status = TRUE;
UPDATE departments SET budget_limit = budget_limit + 50000 WHERE department_name = 'Research';
UPDATE project_tasks SET priority_level = 5 WHERE priority_level > 5;
UPDATE employees SET salary = 100000 WHERE email = 'j.doe@company.com';
UPDATE projects SET priority_score = 100 WHERE project_name = 'AI Initiative';
UPDATE departments SET internal_code = 'ENGR' WHERE department_name = 'Engineering';
UPDATE departments SET internal_code = 'HRDE' WHERE department_name = 'Human Resources';
UPDATE departments SET internal_code = 'MRKT' WHERE department_name = 'Marketing';
UPDATE employees SET phone_number = '555-9999' WHERE email = 'j.smith@company.com';
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 5, 'Data Analyst');
UPDATE projects SET end_date = '2025-12-31' WHERE project_name = 'AI Initiative';
UPDATE project_tasks SET status_code = 'IN_PROGRESS' WHERE task_name = 'Frontend Wireframes';
UPDATE project_tasks SET estimated_hours = 15 WHERE task_name = 'Frontend Wireframes';
UPDATE employees SET salary = salary + 1000 WHERE department_id = 3;
UPDATE departments SET location_code = 'ENG-002' WHERE department_name = 'Engineering';
UPDATE project_tasks SET task_name = 'Initial Schema Design' WHERE task_name = 'Database Schema Setup';
UPDATE projects SET project_name = 'AI Research Initiative' WHERE project_name = 'AI Initiative';
UPDATE project_members SET role_description = 'Senior Data Analyst' WHERE employee_id = 5 AND project_id = 3;
UPDATE employees SET active_status = FALSE WHERE hire_date < '2019-01-01';
UPDATE projects SET priority_score = 10 WHERE priority_score = 0;
UPDATE project_tasks SET priority_level = 1 WHERE priority_level IS NULL;
UPDATE departments SET location_code = 'HQ-001' WHERE location_code = 'ENG-001';
UPDATE project_tasks SET status_code = 'TODO' WHERE status_code IS NULL;
UPDATE projects SET cost_center = 'CC-999' WHERE cost_center = 'CC-001';
UPDATE project_tasks SET deadline = CURRENT_TIMESTAMP + INTERVAL '1 day';
UPDATE employees SET last_name = 'Smith-Doe' WHERE last_name = 'Smith';
UPDATE departments SET internal_code = 'TEST' WHERE internal_code = 'GEN';
UPDATE projects SET project_name = 'Legacy Migration' WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET status_code = 'DONE' WHERE status_code = 'COMPLETED';
UPDATE employees SET phone_number = '555-1234' WHERE phone_number = '000-000-0000';
UPDATE projects SET priority_score = priority_score + 1;
UPDATE departments SET budget_limit = budget_limit * 1.1;
UPDATE employees SET salary = CAST(salary * 1.02 AS INTEGER);
UPDATE project_tasks SET estimated_hours = estimated_hours + 5;
UPDATE project_members SET role_description = 'Super Admin' WHERE role_description = 'Lead Architect';
UPDATE projects SET is_active = TRUE WHERE project_name = 'Legacy Migration';
UPDATE employees SET active_status = TRUE WHERE active_status IS NULL;
UPDATE departments SET internal_code = 'DEPT' WHERE internal_code IS NULL;
UPDATE project_tasks SET priority_level = 3 WHERE priority_level = 0;
UPDATE project_members SET role_description = 'Member' WHERE role_description IS NULL;
UPDATE projects SET cost_center = 'CC-000' WHERE cost_center IS NULL;
UPDATE employees SET salary = 50000 WHERE salary < 50000;
UPDATE departments SET budget_limit = 100000 WHERE budget_limit < 100000;
UPDATE projects SET priority_score = 1 WHERE priority_score < 1;
UPDATE employees SET department_id = 1 WHERE department_id IS NULL;
UPDATE project_tasks SET status_code = 'NEW' WHERE status_code = 'TODO';
UPDATE departments SET created_at = CURRENT_TIMESTAMP WHERE department_id > 0;
UPDATE projects SET start_date = CURRENT_DATE WHERE start_date IS NULL;
UPDATE project_tasks SET task_name = UPPER(task_name) WHERE task_id > 0;
UPDATE employees SET first_name = INITCAP(first_name) WHERE employee_id > 0;
UPDATE departments SET department_name = UPPER(department_name) WHERE department_id > 0;
UPDATE projects SET project_name = INITCAP(project_name) WHERE project_id > 0;
UPDATE project_tasks SET status_code = LOWER(status_code) WHERE task_id > 0;
UPDATE employees SET email = LOWER(email) WHERE employee_id > 0;
UPDATE projects SET cost_center = UPPER(cost_center) WHERE project_id > 0;
UPDATE departments SET location_code = UPPER(location_code) WHERE department_id > 0;
UPDATE project_members SET role_description = INITCAP(role_description) WHERE project_id > 0;
UPDATE departments SET internal_code = UPPER(internal_code) WHERE department_id > 0