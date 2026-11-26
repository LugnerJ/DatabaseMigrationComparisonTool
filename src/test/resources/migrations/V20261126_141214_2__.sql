DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_worked INTEGER,
    assignment_date DATE
);

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B', CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 85000.00, 5, 'Senior Dev');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-06-15', 92000.00, 4, 'Lead Dev');

INSERT INTO tasks VALUES (5001, 101, 'Refactor Auth', 'Rewrite legacy auth module', 1, '2024-12-31', 'In Progress', 40);
INSERT INTO tasks VALUES (5002, 102, 'API Gateway', 'Setup new gateway infrastructure', 2, '2024-11-20', 'Pending', 80);

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager VARCHAR(100);

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_emp ON tasks(emp_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);

UPDATE employees SET salary = salary * 1.05 WHERE performance_score > 4;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';

INSERT INTO project_assignments VALUES (10001, 5001, 101, 10, '2024-01-10');
INSERT INTO project_assignments VALUES (10002, 5002, 102, 20, '2024-01-12');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, performance_score, job_title)
VALUES (103, 2, 'Alice', 'Brown', 'abrown@corp.com', '2022-03-01', 75000.00, 3, 'Marketing Lead');

INSERT INTO tasks (task_id, emp_id, title, description, priority, due_date, status, estimated_hours)
VALUES (5003, 103, 'Social Media Campaign', 'Quarterly campaign launch', 3, '2024-10-01', 'Planned', 120);

ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE tasks RENAME COLUMN description TO details;

UPDATE tasks SET status = 'Completed' WHERE task_id = 5001;

GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;
REVOKE ALL PRIVILEGES ON TABLE departments FROM analyst_user;
GRANT SELECT ON departments TO analyst_user;

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO project_assignments (assignment_id, task_id, emp_id, hours_worked, assignment_date)
VALUES (10003, 5003, 103, 5, '2024-02-01');

UPDATE employees SET salary = 95000 WHERE emp_id = 101;
UPDATE departments SET regional_manager = 'Robert Miller' WHERE dept_id = 1;
UPDATE departments SET regional_manager = 'Sarah Jenkins' WHERE dept_id = 2;

CREATE TABLE audit_log (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log VALUES (1, 'INSERT', 'employees', CURRENT_TIMESTAMP);
INSERT INTO audit_log VALUES (2, 'UPDATE', 'tasks', CURRENT_TIMESTAMP);

ALTER TABLE audit_log ADD COLUMN user_name VARCHAR(50);
ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);

UPDATE audit_log SET user_name = 'admin' WHERE log_id = 1;
UPDATE audit_log SET user_name = 'admin' WHERE log_id = 2;

CREATE INDEX idx_audit_table ON audit_log(target_table);
GRANT SELECT ON audit_log TO manager_user;