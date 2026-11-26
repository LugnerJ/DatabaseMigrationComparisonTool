DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    CONSTRAINT fk_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    assigned_to INTEGER,
    task_title VARCHAR(200),
    priority_level INTEGER,
    estimated_hours NUMERIC(5, 2),
    start_date DATE,
    due_date DATE,
    status VARCHAR(50),
    CONSTRAINT fk_emp FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER,
    comment_body TEXT,
    author_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    user_performed VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER,
    project_code VARCHAR(20),
    role_name VARCHAR(50),
    allocated_percentage INTEGER,
    CONSTRAINT fk_emp_proj FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 250000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 1, 'john.doe@corp.com', '2020-01-15', 95000);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 1, 'jane.smith@corp.com', '2021-03-22', 98000);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 2, 'alice.brown@corp.com', '2019-07-10', 75000);

INSERT INTO tasks VALUES (1, 101, 'Database Refactor', 1, 40.00, '2023-10-01', '2023-10-15', 'IN_PROGRESS');
INSERT INTO tasks VALUES (2, 102, 'API Documentation', 2, 20.00, '2023-10-05', '2023-10-20', 'OPEN');
INSERT INTO tasks VALUES (3, 103, 'Client Meeting', 1, 5.00, '2023-10-12', '2023-10-12', 'COMPLETED');

INSERT INTO project_assignments VALUES (1, 101, 'PRJ-001', 'Lead Developer', 100);
INSERT INTO project_assignments VALUES (2, 102, 'PRJ-001', 'Backend Dev', 100);
INSERT INTO project_assignments VALUES (3, 103, 'PRJ-002', 'Sales Lead', 50);

INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (1, 1, 'Starting refactor of core tables.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (2, 1, 'Progressing well.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (3, 2, 'Need feedback from design team.', 102);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

INSERT INTO audit_logs (event_type, table_name, user_performed, severity_level) VALUES ('INSERT', 'employees', 'admin', 'LOW');
INSERT INTO audit_logs (event_type, table_name, user_performed, severity_level) VALUES ('UPDATE', 'tasks', 'manager_user', 'MEDIUM');
INSERT INTO audit_logs (event_type, table_name, user_performed, severity_level) VALUES ('DELETE', 'project_assignments', 'manager_user', 'HIGH');

INSERT INTO departments VALUES (4, 'Marketing', 'Building D', 150000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 80000.00, TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (6, 'Finance', 'Building F', 200000.00, TRUE, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (104, 'Bob', 'Johnson', 3, 'bob.j@corp.com', '2022-02-01', 60000, 'A', '555-0101');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 4, 'c.davis@corp.com', '2022-05-15', 65000, 'B', '555-0102');
INSERT INTO employees VALUES (106, 'Eve', 'White', 5, 'e.white@corp.com', '2021-11-20', 85000, 'C', '555-0103');

INSERT INTO tasks VALUES (4, 104, 'Payroll Audit', 3, 15.00, '2023-11-01', '2023-11-05', 'OPEN', 5);
INSERT INTO tasks VALUES (5, 105, 'Campaign Launch', 2, 80.00, '2023-11-10', '2023-12-01', 'IN_PROGRESS', 8);
INSERT INTO tasks VALUES (6, 106, 'Review Contract', 1, 10.00, '2023-11-15', '2023-11-16', 'OPEN', 3);

INSERT INTO project_assignments (assignment_id, emp_id, project_code, role_name, allocated_percentage, start_date) VALUES (4, 104, 'PRJ-003', 'Admin', 100, '2023-11-01');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, role_name, allocated_percentage, start_date) VALUES (5, 105, 'PRJ-004', 'Coordinator', 100, '2023-11-10');
INSERT INTO project_assignments (assignment_id, emp_id, project_code, role_name, allocated_percentage, start_date) VALUES (6, 106, 'PRJ-005', 'Consultant', 25, '2023-11-15');

INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (4, 4, 'Ready to start.', 104);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (5, 5, 'Waiting for assets.', 105);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (6, 6, 'Requires legal sign off.', 106);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET status = 'COMPLETED' WHERE due_date < '2023-11-01';
UPDATE departments SET budget_allocation = budget_allocation + 10000 WHERE dept_id = 2;

INSERT INTO audit_logs (event_type, table_name, user_performed, severity_level) VALUES ('BATCH_UPDATE', 'employees', 'system', 'LOW');
INSERT INTO audit_logs (event_type, table_name, user_performed, severity_level) VALUES ('BATCH_UPDATE', 'tasks', 'system', 'LOW');
INSERT INTO audit_logs (event_type, table_name, user_performed, severity_level) VALUES ('BATCH_UPDATE', 'departments', 'system', 'LOW');