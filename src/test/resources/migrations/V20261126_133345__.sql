DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    hours_allocated INTEGER
);
CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    action_type VARCHAR(50),
    affected_table VARCHAR(50),
    affected_row_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, role) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, role) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, role) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-10', 2, 70000, 'Specialist');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (11, 'Market Analysis', '2023-02-01', '2023-08-30', 'Planned', 2);
INSERT INTO tasks (task_id, project_id, description, assigned_to, due_date, complexity_score) VALUES (1001, 10, 'Database setup', 101, '2023-02-15 17:00:00', 5);
INSERT INTO tasks (task_id, project_id, description, assigned_to, due_date, complexity_score) VALUES (1002, 10, 'API development', 102, '2023-03-20 17:00:00', 8);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project, hours_allocated) VALUES (1, 10, 101, 'Lead Architect', 400);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project, hours_allocated) VALUES (2, 10, 102, 'Backend Dev', 600);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_in_project, hours_allocated) VALUES (3, 11, 103, 'Research Analyst', 200);
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (1, 'INSERT', 'employees', 101, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (2, 'INSERT', 'employees', 102, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (3, 'INSERT', 'employees', 103, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (4, 'INSERT', 'projects', 10, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (5, 'INSERT', 'projects', 11, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (6, 'INSERT', 'tasks', 1001, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (7, 'INSERT', 'tasks', 1002, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (8, 'INSERT', 'project_assignments', 1, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (9, 'INSERT', 'project_assignments', 2, 'admin');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (10, 'INSERT', 'project_assignments', 3, 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE emp_id = 103;
UPDATE projects SET manager_id = 101, client_name = 'Alpha Corp' WHERE project_id = 10;
UPDATE projects SET manager_id = 103, client_name = 'Beta Inc' WHERE project_id = 11;
UPDATE tasks SET priority_label = 'High', milestone_name = 'MVP' WHERE task_id = 1001;
UPDATE tasks SET priority_label = 'Medium', milestone_name = 'Phase 1' WHERE task_id = 1002;
UPDATE departments SET cost_center_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET cost_center_code = 'MKT-001' WHERE dept_id = 2;
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (11, 'UPDATE', 'employees', 101, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (12, 'UPDATE', 'employees', 102, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (13, 'UPDATE', 'employees', 103, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (14, 'UPDATE', 'projects', 10, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (15, 'UPDATE', 'projects', 11, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (16, 'UPDATE', 'tasks', 1001, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (17, 'UPDATE', 'tasks', 1002, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (18, 'UPDATE', 'departments', 1, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (19, 'UPDATE', 'departments', 2, 'system');
INSERT INTO audit_logs (log_id, action_type, affected_table, affected_row_id, performed_by) VALUES (20, 'INFO', 'database', 0, 'system');