DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    managed_by INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 'NYC', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Marketing', 'SF', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by) VALUES (50, 'Cloud Migration', '2023-01-01', '2023-12-31', 'ACTIVE', 101);
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to, deadline) VALUES (1001, 50, 'Setup Database Cluster', 1, 101, '2023-06-01 17:00:00');
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to, deadline) VALUES (1002, 50, 'Audit Security Configs', 2, 102, '2023-07-01 17:00:00');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1001, 'Phase 1 completed successfully', 101);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1002, 'Reviewing access controls', 102);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_active) VALUES (50, 101, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_active) VALUES (50, 102, 'Consultant', TRUE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1002;
UPDATE projects SET priority_level = 'HIGH' WHERE project_id = 50;
UPDATE project_assignments SET start_date = '2023-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2023-02-01' WHERE assignment_id = 2;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, internal_code) VALUES (3, 'HR', 'CHI', 150000.00, 'HR-001');
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit, internal_code) VALUES (4, 'Sales', 'LA', 300000.00, 'SLS-001');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade, phone_number) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 3, 3, '555-0303');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary_grade, phone_number) VALUES (104, 'David', 'Davis', 'david@company.com', '2022-06-15', 4, 3, '555-0404');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, managed_by, priority_level) VALUES (60, 'Q3 Campaign', '2023-07-01', '2023-09-30', 'PLANNING', 102, 'MEDIUM');
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (1003, 60, 'Market Analysis', 2, 104, '2023-08-01 17:00:00', 80);
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to, deadline, estimated_hours) VALUES (1004, 60, 'Budget Allocation', 3, 103, '2023-08-15 17:00:00', 40);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (1003, 'Data collection started', 104, 'INTERNAL');
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (1004, 'Need approval from HR head', 103, 'PUBLIC');
INSERT INTO project_assignments (project_id, emp_id, role_description, is_active, start_date) VALUES (60, 103, 'Financial Admin', TRUE, '2023-07-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, is_active, start_date) VALUES (60, 104, 'Data Analyst', TRUE, '2023-07-01');
COMMIT;