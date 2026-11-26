DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    name VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    team_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_date DATE
);

CREATE TABLE employee_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    action_type VARCHAR(50),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON team_members TO manager_user;
GRANT SELECT ON project_assignments TO manager_user;
GRANT SELECT, INSERT ON employee_logs TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON team_members TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 300000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (4, 'Sales', 'Building D', 400000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (5, 'HR', 'Building E', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Davis', 'david@company.com', 3, '2022-06-10', 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 4, '2023-01-01', 80000);

INSERT INTO projects (proj_id, title, start_date, end_date, priority, manager_id) VALUES (1, 'Alpha', '2024-01-01', '2024-06-30', 1, 101);
INSERT INTO projects (proj_id, title, start_date, end_date, priority, manager_id) VALUES (2, 'Beta', '2024-02-01', '2024-07-31', 2, 101);
INSERT INTO projects (proj_id, title, start_date, end_date, priority, manager_id) VALUES (3, 'Gamma', '2024-03-01', '2024-08-31', 3, 102);

INSERT INTO tasks (task_id, proj_id, name, status, estimated_hours, actual_hours, due_date) VALUES (1, 1, 'Requirement Analysis', 'Done', 40, 45, '2024-02-01');
INSERT INTO tasks (task_id, proj_id, name, status, estimated_hours, actual_hours, due_date) VALUES (2, 1, 'System Design', 'In Progress', 80, 20, '2024-03-01');
INSERT INTO tasks (task_id, proj_id, name, status, estimated_hours, actual_hours, due_date) VALUES (3, 2, 'UI Design', 'Pending', 60, 0, '2024-03-15');

INSERT INTO task_comments (comment_id, task_id, emp_id, content) VALUES (1, 1, 101, 'Analysis complete.');
INSERT INTO task_comments (comment_id, task_id, emp_id, content) VALUES (2, 2, 102, 'Design phase started.');

INSERT INTO team_members (team_id, proj_id, emp_id, role_name) VALUES (1, 1, 101, 'Lead');
INSERT INTO team_members (team_id, proj_id, emp_id, role_name) VALUES (2, 1, 102, 'Developer');
INSERT INTO team_members (team_id, proj_id, emp_id, role_name) VALUES (3, 2, 103, 'Designer');

INSERT INTO project_assignments (assignment_id, proj_id, emp_id, assigned_date) VALUES (1, 1, 101, '2024-01-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, assigned_date) VALUES (2, 1, 102, '2024-01-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, assigned_date) VALUES (3, 2, 103, '2024-02-01');

INSERT INTO employee_logs (log_id, emp_id, action_type, details) VALUES (1, 101, 'LOGIN', 'System access granted.');
INSERT INTO employee_logs (log_id, emp_id, action_type, details) VALUES (2, 102, 'TASK_UPDATE', 'Updated task status.');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE team_members ADD COLUMN join_date DATE;
ALTER TABLE project_assignments ADD COLUMN assigned_role_type VARCHAR(50);
ALTER TABLE employee_logs ADD COLUMN ip_address VARCHAR(45);

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'DSN-02' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-03' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SLS-04' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'HR-05' WHERE dept_id = 5;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET budget_estimate = 50000.00 WHERE proj_id = 1;
UPDATE projects SET budget_estimate = 30000.00 WHERE proj_id = 2;
UPDATE projects SET budget_estimate = 20000.00 WHERE proj_id = 3;

UPDATE tasks SET difficulty_level = 5 WHERE task_id = 1;
UPDATE tasks SET difficulty_level = 8 WHERE task_id = 2;
UPDATE tasks SET difficulty_level = 3 WHERE task_id = 3;

UPDATE task_comments SET importance_level = 'High' WHERE comment_id = 1;
UPDATE task_comments SET importance_level = 'Medium' WHERE comment_id = 2;

UPDATE team_members SET join_date = '2024-01-01' WHERE team_id = 1;
UPDATE team_members SET join_date = '2024-01-05' WHERE team_id = 2;
UPDATE team_members SET join_date = '2024-02-01' WHERE team_id = 3;

UPDATE project_assignments SET assigned_role_type = 'Primary' WHERE assignment_id = 1;
UPDATE project_assignments SET assigned_role_type = 'Secondary' WHERE assignment_id = 2;
UPDATE project_assignments SET assigned_role_type = 'Primary' WHERE assignment_id = 3;

UPDATE employee_logs SET ip_address = '192.168.1.1' WHERE log_id = 1;
UPDATE employee_logs SET ip_address = '192.168.1.2' WHERE log_id = 2;

UPDATE departments SET active_status = TRUE;
UPDATE employees SET address = '123 Main St' WHERE emp_id = 101;
UPDATE employees SET address = '456 Oak Ave' WHERE emp_id = 102;
UPDATE employees SET address = '789 Pine Rd' WHERE emp_id = 103;

UPDATE tasks SET notes = 'Completed on time.' WHERE task_id = 1;
UPDATE tasks SET notes = 'Ongoing development.' WHERE task_id = 2;
UPDATE tasks SET notes = 'Awaiting approval.' WHERE task_id = 3;

UPDATE projects SET category = 'Software' WHERE proj_id = 1;
UPDATE projects SET category = 'Software' WHERE proj_id = 2;
UPDATE projects SET category = 'Research' WHERE proj_id = 3;

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';

COMMIT;