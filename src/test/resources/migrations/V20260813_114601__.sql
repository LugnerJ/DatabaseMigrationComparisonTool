DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO projects (project_name, manager_id, status) VALUES ('Database Migration', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (1, 2, 'Setup schema', 1);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (department_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (department_name, budget) VALUES ('Support', 120000.00);
INSERT INTO departments (department_name, budget) VALUES ('Finance', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('Research', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice@corp.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob@corp.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie@corp.com', 4, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Black', 'david@corp.com', 5, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Yellow', 'eve@corp.com', 6, 110000);
INSERT INTO projects (project_name, manager_id, status) VALUES ('Cloud Infra', 2, 'Planning');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Security Audit', 3, 'Open');
INSERT INTO projects (project_name, manager_id, status) VALUES ('User Portal', 4, 'Closed');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Mobile App', 5, 'In Progress');
INSERT INTO projects (project_name, manager_id, status) VALUES ('Data Pipeline', 6, 'Planning');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 3, 'Create vpc', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (2, 4, 'Setup subnets', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 5, 'Run scanner', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (4, 6, 'Login page', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (4, 2, 'Auth API', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (5, 3, 'UI Design', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (6, 4, 'ETL scripts', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (6, 5, 'Clean data', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (6, 6, 'Validate records', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority) VALUES (3, 2, 'Fix bugs', 2);
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
REVOKE ALL PRIVILEGES ON TABLE employees FROM developer;
GRANT SELECT (employee_id, first_name, last_name, email) ON TABLE employees TO developer;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Closed';
DELETE FROM project_tasks WHERE priority > 5;
UPDATE departments SET budget = budget + 10000 WHERE department_name = 'Engineering';
UPDATE employees SET job_title = 'Senior Developer' WHERE first_name = 'John';
UPDATE employees SET job_title = 'Lead Architect' WHERE first_name = 'Jane';
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 5;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 6;
UPDATE project_tasks SET estimated_hours = 25 WHERE task_id = 7;
UPDATE project_tasks SET estimated_hours = 35 WHERE task_id = 8;
UPDATE project_tasks SET estimated_hours = 50 WHERE task_id = 9;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 10;