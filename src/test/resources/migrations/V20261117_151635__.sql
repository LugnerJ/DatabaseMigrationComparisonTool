DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'New York');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'HR', 150000.00, 'London');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'Marketing', 250000.00, 'Tokyo');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 75000, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (2, 'Data Warehouse', '2023-06-01', '2024-06-01', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, due_date) VALUES (1, 1, 'Setup VPC', 101, 'Completed', '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, due_date) VALUES (2, 1, 'Deploy DB', 102, 'In Progress', '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, due_date) VALUES (3, 2, 'Design Schema', 101, 'Pending', '2023-07-01');

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN preference_theme VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN assignment_date DATE;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);

INSERT INTO departments (dept_id, name, budget, location, contact_email) VALUES (4, 'Sales', 300000.00, 'Berlin', 'sales@company.com');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, active_status) VALUES (104, 'David', 'Miller', 'david@company.com', '2022-05-15', 88000, 4, TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id, estimated_hours) VALUES (3, 'AI Research', '2023-09-01', '2025-09-01', 1, 101, 2000);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, status, due_date, priority_level) VALUES (4, 3, 'Data Cleaning', 104, 'Pending', '2023-10-01', 3);
INSERT INTO user_profiles (profile_id, emp_id, bio, skills, is_active, preference_theme) VALUES (1, 101, 'Senior Engineer', ARRAY['Java', 'SQL'], TRUE, 'Dark');
INSERT INTO user_profiles (profile_id, emp_id, bio, skills, is_active, preference_theme) VALUES (2, 102, 'Backend Developer', ARRAY['Python', 'Go'], TRUE, 'Light');
INSERT INTO user_profiles (profile_id, emp_id, bio, skills, is_active, preference_theme) VALUES (3, 103, 'HR Coordinator', ARRAY['Communication'], TRUE, 'Dark');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (1, 1, 101, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (2, 1, 102, 'Backend Developer', '2023-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assignment_date) VALUES (3, 2, 101, 'Advisor', '2023-06-01');

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN summary SET DATA TYPE VARCHAR(300);
ALTER TABLE user_profiles ALTER COLUMN bio SET DATA TYPE VARCHAR(1000);
ALTER TABLE projects ALTER COLUMN priority TYPE VARCHAR(50) USING priority::VARCHAR;
ALTER TABLE employees ALTER COLUMN base_salary TYPE NUMERIC(12, 2) USING base_salary::NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN priority_level TYPE VARCHAR(20) USING priority_level::VARCHAR;
ALTER TABLE projects ALTER COLUMN estimated_hours TYPE BIGINT;
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE project_assignments ALTER COLUMN role_description TYPE VARCHAR(500);

UPDATE employees SET base_salary = base_salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET budget_allocation = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_allocation = 75000.00 WHERE project_id = 2;
UPDATE projects SET budget_allocation = 100000.00 WHERE project_id = 3;
UPDATE project_tasks SET status = 'Started' WHERE status = 'In Progress';
UPDATE user_profiles SET preference_theme = 'Midnight' WHERE preference_theme = 'Dark';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE departments SET audit_code = 'AUD-001' WHERE dept_id = 1;
UPDATE departments SET audit_code = 'AUD-002' WHERE dept_id = 2;
UPDATE departments SET audit_code = 'AUD-003' WHERE dept_id = 3;
UPDATE departments SET audit_code = 'AUD-004' WHERE dept_id = 4;