DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(18, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON audit_logs TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'New York');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'HR', 'London');
INSERT INTO departments (dept_id, dept_name, location) VALUES (3, 'Finance', 'Tokyo');
INSERT INTO departments (dept_id, dept_name, location) VALUES (4, 'Marketing', 'Berlin');
INSERT INTO departments (dept_id, dept_name, location) VALUES (5, 'Operations', 'Sydney');

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', 85000, 1, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', 75000, 1, '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', 95000, 2, '2019-11-05');

INSERT INTO projects (project_id, project_name, budget, start_date, status, manager_id) VALUES (501, 'Alpha', 500000, '2023-01-01', 'Active', 101);
INSERT INTO projects (project_id, project_name, budget, start_date, status, manager_id) VALUES (502, 'Beta', 250000, '2023-06-01', 'Planned', 101);
INSERT INTO projects (project_id, project_name, budget, start_date, status, manager_id) VALUES (503, 'Gamma', 750000, '2022-09-15', 'Completed', 103);

INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1001, 501, 'Setup environment', 1, 102, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1002, 501, 'Database design', 2, 102, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, assigned_to, due_date) VALUES (1003, 502, 'Market analysis', 1, 101, '2023-07-01');

INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Added project Alpha');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Added project Beta');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Added project Gamma');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Archived' WHERE status = 'Completed';
UPDATE project_tasks SET completed = TRUE WHERE due_date < CURRENT_DATE;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('schema', 'ALTER', 'admin', 'Added columns to core tables');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('schema', 'ALTER', 'admin', 'Added phone number to employees');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('schema', 'ALTER', 'admin', 'Added description to projects');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('schema', 'ALTER', 'admin', 'Added budget center to departments');
INSERT INTO audit_logs (table_name, action_type, performed_by, details) VALUES ('schema', 'ALTER', 'admin', 'Added estimated hours to tasks');

-- End of migration script generating complex state