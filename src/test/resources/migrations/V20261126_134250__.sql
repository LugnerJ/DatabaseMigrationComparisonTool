DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, office_location) VALUES ('Marketing', 'Building B');
INSERT INTO departments (dept_name, office_location) VALUES ('Human Resources', 'Building C');
INSERT INTO departments (dept_name, office_location) VALUES ('Finance', 'Building D');
INSERT INTO departments (dept_name, office_location) VALUES ('Operations', 'Building E');

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jsmith@company.com', 1, 92000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Brown', 'bbrown@company.com', 2, 70000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Davis', 'adavis@company.com', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Wilson', 'cwilson@company.com', 4, 75000.00);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 500000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Mobile App', 250000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Audit', 100000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Q4 Marketing', 50000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Upgrade', 75000.00, 'active');

INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 'Server Setup', 1, 40, 1);
INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (1, 'Data Migration', 2, 80, 2);
INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (2, 'UI Design', 1, 60, 3);
INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (3, 'Log Review', 3, 20, 4);
INSERT INTO tasks (project_id, task_description, priority, estimated_hours, assigned_to) VALUES (5, 'Backup Cleanup', 2, 10, 5);

INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Engineer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (5, 5, 'Administrator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 4;
UPDATE tasks SET priority = 1 WHERE priority > 3;
UPDATE departments SET office_location = 'Building F' WHERE dept_id = 5;
UPDATE project_assignments SET is_active = FALSE WHERE role = 'Consultant';

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('David', 'Miller', 'dmiller@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Eva', 'Wilson', 'ewilson@company.com', 2, 72000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Frank', 'Moore', 'fmoore@company.com', 3, 68000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Grace', 'Taylor', 'gtaylor@company.com', 4, 78000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Hank', 'Anderson', 'handerson@company.com', 5, 82000.00);

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN description SET DEFAULT 'No description provided';
ALTER TABLE tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'General Staff'