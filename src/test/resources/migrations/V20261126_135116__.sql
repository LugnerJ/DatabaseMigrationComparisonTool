DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_title VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INT
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    log_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_worked INT,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_logs TO developer_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Support', 'SPT');

INSERT INTO employees (dept_id, full_name, email, salary) VALUES (1, 'John Doe', 'john@company.com', 80000);
INSERT INTO employees (dept_id, full_name, email, salary) VALUES (1, 'Jane Smith', 'jane@company.com', 85000);
INSERT INTO employees (dept_id, full_name, email, salary) VALUES (2, 'Alice Brown', 'alice@company.com', 60000);
INSERT INTO employees (dept_id, full_name, email, salary) VALUES (3, 'Bob White', 'bob@company.com', 55000);
INSERT INTO employees (dept_id, full_name, email, salary) VALUES (4, 'Charlie Black', 'charlie@company.com', 70000);

INSERT INTO projects (project_name, priority, description) VALUES ('Website Redesign', 1, 'Modernizing the front end');
INSERT INTO projects (project_name, priority, description) VALUES ('Database Migration', 2, 'Moving to Postgres 16');
INSERT INTO projects (project_name, priority, description) VALUES ('Mobile App', 3, 'New iOS and Android release');
INSERT INTO projects (project_name, priority, description) VALUES ('Cloud Infra', 1, 'Scaling the AWS architecture');
INSERT INTO projects (project_name, priority, description) VALUES ('Security Audit', 2, 'Reviewing compliance standards');

INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours) VALUES (1, 1, 'Setup environment', 'Done', 10);
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours) VALUES (2, 2, 'Write migration scripts', 'In Progress', 40);
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours) VALUES (3, 3, 'Design UI mockups', 'Pending', 30);
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours) VALUES (4, 1, 'Configure VPC', 'In Progress', 20);
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours) VALUES (5, 2, 'Analyze logs', 'Pending', 15);

INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (1, 8, 'Initial setup complete');
INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (2, 5, 'Began writing SQL');
INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (4, 4, 'Cloud VPC routing');

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (3, 3, 'Designer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (4, 1, 'Architect');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (5, 2, 'Security Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 15000.00 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 5000.00 WHERE project_id = 5;

UPDATE tasks SET priority_level = 'HIGH' WHERE task_id = 1;
UPDATE tasks SET priority_level = 'CRITICAL' WHERE task_id = 2;
UPDATE tasks SET priority_level = 'LOW' WHERE task_id = 3;
UPDATE tasks SET priority_level = 'HIGH' WHERE task_id = 4;
UPDATE tasks SET priority_level = 'MEDIUM' WHERE task_id = 5;

UPDATE departments SET location = 'Building A' WHERE dept_id = 1;
UPDATE departments SET location = 'Building B' WHERE dept_id = 2;
UPDATE departments SET location = 'Building C' WHERE dept_id = 3;
UPDATE departments SET location = 'Building D' WHERE dept_id = 4;
UPDATE departments SET location = 'Building E' WHERE dept_id = 5;

INSERT INTO employees (dept_id, full_name, email, salary, phone_number, address) VALUES (1, 'Dave Clark', 'dave@company.com', 75000, '555-0106', 'Street 1');
INSERT INTO employees (dept_id, full_name, email, salary, phone_number, address) VALUES (2, 'Eve Davis', 'eve@company.com', 65000, '555-0107', 'Street 2');
INSERT INTO employees (dept_id, full_name, email, salary, phone_number, address) VALUES (3, 'Frank Miller', 'frank@company.com', 50000, '555-0108', 'Street 3');
INSERT INTO employees (dept_id, full_name, email, salary, phone_number, address) VALUES (4, 'Grace Wilson', 'grace@company.com', 80000, '555-0109', 'Street 4');
INSERT INTO employees (dept_id, full_name, email, salary, phone_number, address) VALUES (5, 'Hank Moore', 'hank@company.com', 45000, '555-0110', 'Street 5');

INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours, priority_level) VALUES (1, 6, 'Unit testing', 'Pending', 20, 'HIGH');
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours, priority_level) VALUES (2, 7, 'Backup testing', 'Pending', 10, 'MEDIUM');
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours, priority_level) VALUES (3, 8, 'API doc', 'Pending', 5, 'LOW');
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours, priority_level) VALUES (4, 9, 'Firewall setup', 'Pending', 12, 'CRITICAL');
INSERT INTO tasks (project_id, assigned_to, task_title, status, estimated_hours, priority_level) VALUES (5, 10, 'Write report', 'Pending', 25, 'HIGH');

INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (6, 2, 'Reviewing tests');
INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (7, 1, 'Backup verification');
INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (8, 0, 'Start planned');
INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (9, 3, 'Network audit');
INSERT INTO task_logs (task_id, hours_worked, notes) VALUES (10, 5, 'Compliance findings')