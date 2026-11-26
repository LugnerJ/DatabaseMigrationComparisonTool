DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 95000.00);

INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'Active');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Brand Refresh', 2, '2023-02-01', 'Planning');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Initial Assessment', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Backup', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (2, 'Market Research', 3, 1);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(200);

INSERT INTO employees (first_name, last_name, email, salary, phone_number, address) VALUES ('David', 'Wilson', 'david@example.com', 65000.00, '555-0101', '123 Maple St');
INSERT INTO employees (first_name, last_name, email, salary, phone_number, address) VALUES ('Eve', 'Davis', 'eve@example.com', 72000.00, '555-0102', '456 Oak St');

UPDATE projects SET description = 'Migrate legacy infrastructure to cloud provider' WHERE project_id = 1;
UPDATE projects SET description = 'Update company logo and brand assets' WHERE project_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(50),
    operation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation) VALUES ('projects', 'UPDATE');
INSERT INTO audit_log (table_name, operation) VALUES ('employees', 'INSERT');

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 3;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO project_manager;

SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT * FROM projects WHERE status = 'Active';

ALTER TABLE projects ADD COLUMN priority_score INTEGER;
UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 5 WHERE project_id = 2;

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

CREATE TABLE department_stats (
    stat_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    quarter INTEGER,
    year INTEGER,
    revenue NUMERIC(15, 2)
);

INSERT INTO department_stats (department_id, quarter, year, revenue) VALUES (1, 1, 2023, 100000.00);
INSERT INTO department_stats (department_id, quarter, year, revenue) VALUES (2, 1, 2023, 50000.00);

GRANT SELECT ON department_stats TO data_analyst;

ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
UPDATE employees SET job_title = 'Software Engineer' WHERE employee_id = 1;
UPDATE employees SET job_title = 'System Admin' WHERE employee_id = 2;
UPDATE employees SET job_title = 'Marketing Manager' WHERE employee_id = 3;

ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
UPDATE projects SET target_audience = 'Internal Staff' WHERE project_id = 1;
UPDATE projects SET target_audience = 'General Public' WHERE project_id = 2;

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE
);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Design Phase', '2023-04-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Testing Phase', '2023-06-01');

ALTER TABLE audit_log ADD COLUMN user_name VARCHAR(100);
UPDATE audit_log SET user_name = 'admin';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;