DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    priority_level SMALLINT,
    project_lead_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INT,
    assigned_to INT REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    commenter_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_manager;

GRANT SELECT ON departments TO app_user;
GRANT SELECT ON employees TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON tasks TO app_user;
GRANT SELECT ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO app_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Sales', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Marketing', 'Building D', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Legal', 'Building E', 200000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 98000, '2019-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Bob', 'Johnson', 'bjohnson@corp.com', 2, 60000, '2021-06-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (104, 'Alice', 'Brown', 'abrown@corp.com', 3, 75000, '2022-02-10');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (105, 'Charlie', 'Davis', 'cdavis@corp.com', 4, 70000, '2021-11-30');

INSERT INTO projects (project_id, project_name, deadline, priority_level, project_lead_id, status) VALUES (501, 'Migration V1', '2024-12-31', 1, 101, 'In Progress');
INSERT INTO projects (project_id, project_name, deadline, priority_level, project_lead_id, status) VALUES (502, 'Internal Audit', '2024-06-30', 2, 103, 'Pending');
INSERT INTO projects (project_id, project_name, deadline, priority_level, project_lead_id, status) VALUES (503, 'Website Refresh', '2024-09-15', 3, 105, 'Planning');

INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to, due_date) VALUES (1001, 501, 'Setup DB', 20, 101, '2024-01-30');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to, due_date) VALUES (1002, 501, 'Migrate Tables', 40, 102, '2024-02-15');
INSERT INTO tasks (task_id, project_id, task_description, estimated_hours, assigned_to, due_date) VALUES (1003, 502, 'Document process', 15, 103, '2024-03-01');

INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9001, 1001, 101, 'Database schema finalized.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9002, 1002, 102, 'Migration script ready for testing.');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9003, 1001, 101, 'Initial data loading completed.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completed_percentage INT;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 105;

UPDATE projects SET budget_estimate = 50000.00, category = 'Infrastructure' WHERE project_id = 501;
UPDATE projects SET budget_estimate = 10000.00, category = 'Compliance' WHERE project_id = 502;
UPDATE projects SET budget_estimate = 25000.00, category = 'Branding' WHERE project_id = 503;

UPDATE departments SET manager_id = 101, region = 'North' WHERE dept_id = 1;
UPDATE departments SET manager_id = 103, region = 'South' WHERE dept_id = 2;
UPDATE departments SET manager_id = 104, region = 'East' WHERE dept_id = 3;
UPDATE departments SET manager_id = 105, region = 'West' WHERE dept_id = 4;
UPDATE departments SET manager_id = NULL, region = 'Global' WHERE dept_id = 5;

UPDATE tasks SET priority = 'High', completed_percentage = 100, notes = 'Completed on time' WHERE task_id = 1001;
UPDATE tasks SET priority = 'Medium', completed_percentage = 50, notes = 'Working on constraints' WHERE task_id = 1002;
UPDATE tasks SET priority = 'Low', completed_percentage = 0, notes = 'Not started' WHERE task_id = 1003;