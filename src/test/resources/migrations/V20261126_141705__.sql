DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 78000.00, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 65000.00, TRUE);
INSERT INTO projects VALUES (1001, 'Database Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO tasks VALUES (5001, 1001, 'Schema Design', 'Define tables and relationships', 1, '2023-02-01 17:00:00');
INSERT INTO tasks VALUES (5002, 1001, 'Data Migration', 'Execute move scripts', 2, '2023-03-01 17:00:00');
INSERT INTO tasks VALUES (5003, 1002, 'Market Research', 'Analyze competitors', 3, '2023-07-01 17:00:00');
INSERT INTO task_comments VALUES (9001, 5001, 'Need to verify constraints', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 5001, 'Added index for performance', 102, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9003, 5002, 'Ready for production', 101, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1001, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (3, 1002, 103, 'Analyst', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', 4, '2022-01-10', 92000.00, TRUE);
INSERT INTO projects VALUES (1003, 'Budget Audit', '2023-09-01', '2023-10-01', 'Active', 4);
INSERT INTO tasks VALUES (5004, 1003, 'Collect Logs', 'Extract financial data', 1, '2023-09-15 17:00:00');
INSERT INTO task_comments VALUES (9004, 5004, 'Data collected', 104, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (4, 1003, 104, 'Auditor', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', 5, '2021-08-12', 95000.00, TRUE);
INSERT INTO projects VALUES (1004, 'Compliance Review', '2023-11-01', '2024-01-01', 'Not Started', 5);
INSERT INTO tasks VALUES (5005, 1004, 'Review Contracts', 'Assess legal risks', 1, '2023-11-15 17:00:00');
INSERT INTO task_comments VALUES (9005, 5005, 'Review initiated', 105, CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (5, 1004, 105, 'Attorney', CURRENT_TIMESTAMP);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;
UPDATE projects SET priority_level = 1 WHERE project_id = 1001;
UPDATE projects SET priority_level = 2 WHERE project_id = 1002;
UPDATE projects SET priority_level = 1 WHERE project_id = 1003;
UPDATE projects SET priority_level = 3 WHERE project_id = 1004;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 5001;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 5002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 5003;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 5004;
UPDATE tasks SET estimated_hours = 50 WHERE task_id = 5005;
UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR001' WHERE department_id = 3;
UPDATE departments SET internal_code = 'FIN01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'LEG01' WHERE department_id = 5;