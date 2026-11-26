DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_role VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    priority VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_role) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_role) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2019-03-22', 95000, 'Lead');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, dept_id, priority_level) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 1, 5);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1001, 501, 101, 'Database Schema Setup', 'IN_PROGRESS', 'HIGH', 40);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1002, 501, 102, 'API Design', 'PENDING', 'MEDIUM', 80);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_dept ON projects(dept_id);
CREATE INDEX idx_task_proj ON project_tasks(proj_id);
CREATE INDEX idx_task_status ON project_tasks(status);

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'R&D', 'Building D', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_role) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2021-06-01', 60000, 'Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_role) VALUES (104, 'Alice', 'White', 'awhite@corp.com', 3, '2020-11-10', 55000, 'Associate');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_role) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 4, '2022-02-15', 70000, 'Manager');

INSERT INTO projects (proj_id, proj_name, start_date, end_date, dept_id, priority_level) VALUES (502, 'Marketing Expansion', '2023-05-01', '2024-05-01', 2, 3);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, dept_id, priority_level) VALUES (503, 'System Audit', '2023-09-01', '2023-11-01', 1, 4);

INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1003, 502, 103, 'Email Campaign', 'PENDING', 'LOW', 20);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1004, 503, 101, 'Log Inspection', 'DONE', 'HIGH', 15);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_name, status, priority, estimated_hours) VALUES (1005, 503, 102, 'Report Generation', 'IN_PROGRESS', 'HIGH', 10);

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN description SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN notes SET DATA TYPE VARCHAR(1000);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM developer_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE(status, notes) ON project_tasks TO developer_user;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_logs (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, user_name) VALUES ('employees', 'UPDATE', 'admin');
INSERT INTO audit_logs (table_name, action_type, user_name) VALUES ('project_tasks', 'DELETE', 'admin');

GRANT SELECT ON audit_logs TO project_manager;

ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'INTERNAL';
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);

UPDATE projects SET category = 'EXTERNAL' WHERE proj_id = 502;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE project_tasks SET priority = 'URGENT' WHERE estimated_hours > 50;

COMMIT;