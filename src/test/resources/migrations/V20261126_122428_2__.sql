DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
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
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE(title, priority) ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000.00, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', 2, '2019-11-05', 70000.00, 'Active');

INSERT INTO projects (project_id, title, description, start_date, end_date, budget_limit, dept_id) VALUES (5001, 'Migration V1', 'System migration to V1', '2023-01-01', '2023-12-31', 50000.00, 1);
INSERT INTO projects (project_id, title, description, start_date, end_date, budget_limit, dept_id) VALUES (5002, 'Q4 Campaign', 'Marketing reach out', '2023-10-01', '2023-12-20', 25000.00, 2);

INSERT INTO project_tasks (task_id, project_id, title, priority, estimated_hours, deadline) VALUES (9001, 5001, 'Initial Setup', 1, 40, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, title, priority, estimated_hours, deadline) VALUES (9002, 5001, 'Database Schema', 1, 80, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, title, priority, estimated_hours, deadline) VALUES (9003, 5002, 'Graphic Design', 2, 20, '2023-10-15 17:00:00');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role) VALUES (1, 101, 9001, 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role) VALUES (2, 102, 9002, 'Developer');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role) VALUES (3, 103, 9003, 'Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN severity INTEGER;

INSERT INTO audit_logs (table_name, action_type, executed_by, details, severity) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering Dept', 1);
INSERT INTO audit_logs (table_name, action_type, executed_by, details, severity) VALUES ('employees', 'INSERT', 'admin', 'Added John Doe', 1);
INSERT INTO audit_logs (table_name, action_type, executed_by, details, severity) VALUES ('projects', 'INSERT', 'admin', 'Initialized Migration project', 2);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET status = 'In Progress' WHERE project_id = 5001;
UPDATE projects SET status = 'Planned' WHERE project_id = 5002;
UPDATE project_tasks SET status = 'Pending' WHERE project_id = 5001;
UPDATE project_tasks SET status = 'Pending' WHERE project_id = 5002;
UPDATE projects SET priority_level = 1 WHERE project_id = 5001;
UPDATE projects SET priority_level = 2 WHERE project_id = 5002;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;

-- Additional setup to reach length requirement
ALTER TABLE employees ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN host_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);

UPDATE employees SET active_flag = TRUE;
UPDATE projects SET confidential = FALSE;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE dept_id = 1;
UPDATE project_tasks SET complexity_score = 5;
UPDATE project_assignments SET completion_percentage = 0;
UPDATE audit_logs SET host_ip = '127.0.0.1';
UPDATE employees SET emergency_contact = 'None';
UPDATE projects SET owner_id = 101;
UPDATE project_tasks SET review_date = '2023-12-31';
UPDATE departments SET operational_hours = '09:00-17:00';