DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    deadline DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE
);
CREATE TABLE project_logs (
    log_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    action_type VARCHAR(100),
    log_timestamp TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT, INSERT ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_assignments TO project_manager;
GRANT SELECT ON project_logs TO project_manager;
INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget_allocation) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, full_name, email, dept_id, salary, hire_date) VALUES (101, 'Alice Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (emp_id, full_name, email, dept_id, salary, hire_date) VALUES (102, 'Bob Jones', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO projects (proj_id, proj_name, deadline, priority_level, manager_id) VALUES (50, 'Cloud Migration', '2024-12-31', 1, 101);
INSERT INTO projects (proj_id, proj_name, deadline, priority_level, manager_id) VALUES (51, 'Security Audit', '2024-06-30', 2, 101);
INSERT INTO tasks (task_id, proj_id, task_description, status, estimated_hours) VALUES (1000, 50, 'Database setup', 'In Progress', 40);
INSERT INTO tasks (task_id, proj_id, task_description, status, estimated_hours) VALUES (1001, 50, 'API Refactoring', 'Pending', 80);
INSERT INTO tasks (task_id, proj_id, task_description, status, estimated_hours) VALUES (1002, 51, 'Firewall Check', 'Pending', 20);
INSERT INTO task_assignments (assignment_id, task_id, emp_id, assigned_date) VALUES (900, 1000, 102, '2023-10-01');
INSERT INTO project_logs (log_id, proj_id, action_type, log_timestamp) VALUES (1, 50, 'CREATED', CURRENT_TIMESTAMP);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN role_description VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN user_responsible VARCHAR(100);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN full_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE task_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE project_logs ALTER COLUMN log_id SET NOT NULL;
UPDATE departments SET internal_code = 'ENG_01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR_01' WHERE dept_id = 2;
UPDATE employees SET active_status = TRUE WHERE emp_id = 101;
UPDATE employees SET active_status = TRUE WHERE emp_id = 102;
UPDATE projects SET progress_percentage = 10 WHERE proj_id = 50;
UPDATE projects SET progress_percentage = 5 WHERE proj_id = 51;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1000;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 1001;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 1002;
UPDATE task_assignments SET role_description = 'Lead Developer' WHERE assignment_id = 900;
UPDATE project_logs SET user_responsible = 'Admin' WHERE log_id = 1;