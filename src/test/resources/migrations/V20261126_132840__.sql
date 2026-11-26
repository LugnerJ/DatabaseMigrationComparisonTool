DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS reporting_user_01;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    performed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT INSERT ON audit_logs TO application_user_01;

GRANT SELECT ON departments TO reporting_user_01;
GRANT SELECT ON employees TO reporting_user_01;
GRANT SELECT ON projects TO reporting_user_01;
GRANT SELECT ON project_members TO reporting_user_01;
GRANT SELECT ON project_tasks TO reporting_user_01;
GRANT SELECT ON audit_logs TO reporting_user_01;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 85000.00, 'Active');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jsmith@company.com', '2021-03-22', 92000.00, 'Active');
INSERT INTO projects VALUES (1, 'Alpha Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO project_tasks VALUES (1, 1, 'Setup DB', 'Initialize schema', 102, '2023-02-01 09:00:00', FALSE);
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering dept');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added John Doe');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Started Alpha Migration');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('project_tasks', 'INSERT', 'admin', 'Assigned DB setup');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);

UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE department_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 1;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1;

INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('departments', 'UPDATE', 'system', 'Added internal codes');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('employees', 'UPDATE', 'system', 'Updated phone numbers');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('projects', 'UPDATE', 'system', 'Updated project budget');
INSERT INTO audit_logs (table_name, operation_type, performed_by, details) VALUES ('project_tasks', 'UPDATE', 'system', 'Added priority score');

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_mgr ON projects(manager_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_assign ON project_tasks(assigned_to);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_audit_op ON audit_logs(operation_type);

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members;
ANALYZE audit_logs;