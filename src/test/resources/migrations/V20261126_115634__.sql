DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT, INSERT ON project_tasks TO junior_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
INSERT INTO departments (dept_id, dept_name, location) VALUES (1, 'Engineering', 'Building A');
INSERT INTO departments (dept_id, dept_name, location) VALUES (2, 'HR', 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 95000, 1);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (5001, 'Migration V16', 102);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (9001, 5001, 'Setup Schema', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (9002, 5001, 'Migrate Data', 101);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to) VALUES (9003, 5001, 'Test Procedures', 102);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 5001, 101, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2, 5001, 102, 'Manager');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('INIT_MIGRATION', 'SYSTEM', 'Initial database setup complete');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('USER_ASSIGN', 'ADMIN', 'Assigned manager to project 5001');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('DEP_CREATED', 'ADMIN', 'Engineering department initialized');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('DEP_CREATED', 'ADMIN', 'HR department initialized');
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET end_date = '2024-12-31' WHERE project_id = 5001;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 9001;
UPDATE departments SET budget = 500000 WHERE dept_id = 1;
UPDATE departments SET budget = 200000 WHERE dept_id = 2;
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('SALARY_ADJUST', 'SYSTEM', 'Annual adjustment applied');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('PROJ_UPDATE', 'SYSTEM', 'Project timeline extended');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('TASK_UPDATE', 'SYSTEM', 'Migration task completed');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('BUDGET_SYNC', 'ADMIN', 'Updated departmental budgets');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('STATUS_CHECK', 'SYSTEM', 'Periodic health check performed');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('SYNC_TASKS', 'SYSTEM', 'Synchronized pending task list');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('CLEANUP', 'ADMIN', 'Purged temporary entries');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('INDEX_REBUILD', 'SYSTEM', 'Rebuilt primary indices');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('USER_ROLE_AUTH', 'ADMIN', 'Validated project_manager role');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('USER_ROLE_AUTH', 'ADMIN', 'Validated junior_developer role');
INSERT INTO audit_logs (event_name, performed_by, details) VALUES ('FINISH_MIG', 'SYSTEM', 'Migration sequence finalized');