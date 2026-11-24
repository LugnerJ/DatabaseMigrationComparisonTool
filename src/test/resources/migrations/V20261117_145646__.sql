DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_name VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'Human Resources', 100000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Finance', 300000.00, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Legal', 150000.00, 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice.smith@corp.com', 85000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob.jones@corp.com', 92000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (103, 'Charlie', 'Brown', 2, 'charlie.brown@corp.com', 70000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (104, 'David', 'Wilson', 3, 'david.wilson@corp.com', 65000);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (105, 'Eve', 'Davis', 4, 'eve.davis@corp.com', 95000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (502, 'Brand Campaign', '2023-03-01', '2023-09-01', 2, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, dept_id) VALUES (503, 'HR Portal', '2023-02-01', '2023-06-01', 3, 3);

INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours) VALUES (1001, 501, 'Setup AWS environment', 'Completed', 40);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours) VALUES (1002, 501, 'Database migration', 'In Progress', 120);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours) VALUES (1003, 502, 'Create landing page', 'Not Started', 60);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name) VALUES (9001, 101, 1001, 'Lead Engineer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name) VALUES (9002, 102, 1002, 'Database Admin');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name) VALUES (9003, 103, 1003, 'Marketing Designer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE project_assignments ADD COLUMN review_comments TEXT;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE projects SET manager_id = 101 WHERE project_id = 501;
UPDATE projects SET manager_id = 103 WHERE project_id = 502;
UPDATE departments SET internal_code = 'ENG' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE dept_id = 2;
UPDATE project_tasks SET due_date = '2023-12-01' WHERE task_id = 1002;
UPDATE project_assignments SET hours_worked = 35 WHERE assignment_id = 9001;

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, middle_name) VALUES (106, 'Frank', 'Miller', 5, 'frank.miller@corp.com', 82000, 'James');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, middle_name) VALUES (107, 'Grace', 'Hopper', 1, 'grace.hopper@corp.com', 120000, 'B');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary, middle_name) VALUES (108, 'Henry', 'Ford', 4, 'henry.ford@corp.com', 110000, 'T');

INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, priority_level) VALUES (1004, 503, 'Training docs', 'Not Started', 20, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, status, estimated_hours, priority_level) VALUES (1005, 501, 'Security Audit', 'Not Started', 80, 1);

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name, hours_worked) VALUES (9004, 104, 1004, 'Training Lead', 0);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_name, hours_worked) VALUES (9005, 107, 1005, 'Security Lead', 0);

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE project_tasks RENAME COLUMN status TO state;
ALTER TABLE project_assignments RENAME COLUMN role_name TO position_title;