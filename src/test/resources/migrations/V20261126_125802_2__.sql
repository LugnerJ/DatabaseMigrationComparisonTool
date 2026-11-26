DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS access_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    user_performed VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE access_logs (
    log_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    access_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    success_flag BOOLEAN
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_trails TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON access_logs TO manager_user;

GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON employees TO developer_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'Legal', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-01', 2, 70000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-06-10', 4, 75000, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, status) VALUES (105, 'Eve', 'Wilson', 'eve@company.com', '2023-01-05', 3, 65000, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id, priority_level) VALUES (501, 'Database Migration', '2024-01-01', '2024-12-31', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id, priority_level) VALUES (502, 'Marketing Campaign', '2024-02-01', '2024-08-01', 103, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id, priority_level) VALUES (503, 'Q3 Sales Push', '2024-07-01', '2024-09-30', 104, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id, priority_level) VALUES (504, 'HR Systems Upgrade', '2024-05-01', '2024-11-30', 105, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, lead_employee_id, priority_level) VALUES (505, 'Legal Compliance Audit', '2024-09-01', '2024-12-01', 101, 1);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1001, 501, 'Schema Design', 101, '2024-02-15', TRUE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1002, 501, 'Query Optimization', 102, '2024-03-01', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1003, 502, 'Social Media Setup', 103, '2024-03-15', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1004, 503, 'Lead Generation', 104, '2024-08-15', FALSE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completed) VALUES (1005, 504, 'Employee Records Export', 105, '2024-06-01', TRUE);

INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2001, 1001, 'Completed initial design', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2002, 1002, 'Working on indices', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2003, 1003, 'Design approved', 103);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2004, 1004, 'Starting outreach', 104);
INSERT INTO task_comments (comment_id, task_id, comment_text, commenter_id) VALUES (2005, 1005, 'Waiting for export', 105);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3001, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3002, 501, 102, 'DBA');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3003, 502, 103, 'Coordinator');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3004, 503, 104, 'Sales Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3005, 504, 105, 'Project Lead');

INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('task_comments', 'INSERT', 'admin');

INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('manager_user', '192.168.1.10', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('developer_user', '192.168.1.11', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('guest', '192.168.1.12', FALSE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('manager_user', '192.168.1.10', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('developer_user', '192.168.1.11', TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN entry_date DATE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE projects SET status_code = 'ACTIVE' WHERE project_id >= 501;
UPDATE tasks SET priority = 'HIGH' WHERE task_id >= 1001;
UPDATE departments SET internal_code = 'DEPT01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'DEPT02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'DEPT03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'DEPT04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'DEPT05' WHERE department_id = 5;

UPDATE project_assignments SET entry_date = '2024-01-01' WHERE assignment_id >= 3001;

INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('tasks', 'UPDATE', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('departments', 'UPDATE', 'admin');
INSERT INTO audit_trails (table_name, operation_type, user_performed) VALUES ('project_assignments', 'UPDATE', 'admin');

DELETE FROM access_logs WHERE log_id = 3;

INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('admin', '127.0.0.1', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('admin', '127.0.0.1', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('admin', '127.0.0.1', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('admin', '127.0.0.1', TRUE);
INSERT INTO access_logs (username, ip_address, success_flag) VALUES ('admin', '127.0.0.1', TRUE);