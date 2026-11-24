DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_id INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to_employee_id INTEGER,
    task_name VARCHAR(255),
    priority_level INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;
INSERT INTO departments (department_id, department_name, location_code) VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments (department_id, department_name, location_code) VALUES (2, 'Design', 'US-CA');
INSERT INTO employees (employee_id, full_name, email, department_id, salary, job_title) VALUES (101, 'Alice Smith', 'alice@company.com', 1, 95000.00, 'Senior Developer');
INSERT INTO employees (employee_id, full_name, email, department_id, salary, job_title) VALUES (102, 'Bob Jones', 'bob@company.com', 1, 80000.00, 'Junior Developer');
INSERT INTO employees (employee_id, full_name, email, department_id, salary, job_title) VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, 75000.00, 'UI Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, department_id) VALUES (5001, 'Alpha Web Portal', '2023-01-01', '2023-12-31', 500000.00, 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status, department_id) VALUES (5002, 'Beta Mobile App', '2023-06-01', '2024-06-01', 300000.00, 'Planning', 1);
INSERT INTO project_members (member_id, project_id, employee_id, role_description, join_date) VALUES (1, 5001, 101, 'Lead Backend', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role_description, join_date) VALUES (2, 5001, 102, 'Frontend Dev', '2023-02-10');
INSERT INTO project_tasks (task_id, project_id, assigned_to_employee_id, task_name, priority_level, deadline, estimated_hours) VALUES (9001, 5001, 102, 'Setup database migration', 1, '2023-10-01 17:00:00', 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to_employee_id, task_name, priority_level, deadline, estimated_hours) VALUES (9002, 5001, 101, 'Refactor authentication logic', 2, '2023-11-15 17:00:00', 40);
INSERT INTO project_tasks (task_id, project_id, assigned_to_employee_id, task_name, priority_level, deadline, estimated_hours) VALUES (9003, 5001, 102, 'Fix CSS header bugs', 3, '2023-10-20 12:00:00', 5);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
INSERT INTO project_tasks (task_id, project_id, assigned_to_employee_id, task_name, priority_level, deadline, estimated_hours, labels) VALUES (9004, 5002, 101, 'Design System architecture', 1, '2023-12-01 10:00:00', 25, 'Architecture');
INSERT INTO project_tasks (task_id, project_id, assigned_to_employee_id, task_name, priority_level, deadline, estimated_hours, labels) VALUES (9005, 5002, 102, 'Prototype navigation', 2, '2023-12-15 10:00:00', 15, 'Frontend');
INSERT INTO project_tasks (task_id, project_id, assigned_to_employee_id, task_name, priority_level, deadline, estimated_hours, labels) VALUES (9006, 5001, 102, 'Documentation cleanup', 4, '2024-01-05 17:00:00', 8, 'Admin');
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE projects SET manager_id = 101 WHERE project_id = 5001;
UPDATE projects SET manager_id = 101 WHERE project_id = 5002;
UPDATE projects SET last_audit_date = CURRENT_TIMESTAMP;
UPDATE departments SET budget_limit = 1000000.00, sector_type = 'Technical' WHERE department_id = 1;
UPDATE departments SET budget_limit = 250000.00, sector_type = 'Creative' WHERE department_id = 2;