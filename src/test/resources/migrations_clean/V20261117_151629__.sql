DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status_code VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT,
    deadline TIMESTAMP
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT ON employees TO junior_dev_user;
GRANT SELECT ON projects TO junior_dev_user;
GRANT SELECT ON project_members TO junior_dev_user;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev_user;
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (2, 'Marketing', 'Munich', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (101, 'Alice', 'Schmidt', 'alice@company.de', '2020-01-15', 75000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES (102, 'Bob', 'Muller', 'bob@company.de', '2021-03-22', 62000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code) VALUES (51, 'Web Portal', '2023-06-01', '2024-06-01', 2, 'PLANNED');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1, 50, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (2, 50, 102, 'Backend Developer');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, deadline) VALUES (1001, 50, 'Database Setup', 101, 20, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, deadline) VALUES (1002, 50, 'API Implementation', 102, 40, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, estimated_hours, deadline) VALUES (1003, 50, 'Security Audit', 101, 15, '2023-04-01 17:00:00');
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_rank INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN join_date DATE;
UPDATE departments SET contact_email = 'hr@company.de' WHERE department_id = 1;
UPDATE departments SET contact_email = 'marketing@company.de' WHERE department_id = 2;
UPDATE projects SET internal_code = 'PRJ-001' WHERE project_id = 50;
UPDATE projects SET internal_code = 'PRJ-002' WHERE project_id = 51;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 1001;
UPDATE project_tasks SET priority_rank = 2 WHERE task_id = 1002;
UPDATE project_tasks SET priority_rank = 3 WHERE task_id = 1003;
UPDATE project_members SET join_date = '2023-01-10' WHERE member_id = 1;
UPDATE project_members SET join_date = '2023-01-15' WHERE member_id = 2;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'DRAFT';
ALTER TABLE departments ALTER COLUMN location_city SET DEFAULT 'Unknown';
ALTER TABLE project_members ALTER COLUMN join_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority_rank SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN deadline SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN contact_email SET DEFAULT 'info@company.de';
ALTER TABLE projects ALTER COLUMN internal_code SET DEFAULT 'N/A';