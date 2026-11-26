DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'NY-01', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Human Resources', 'LA-02', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'ACTIVE');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (501, 'Migration Alpha', '2023-01-01', '2024-01-01', 1, 101);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1001, 501, 102, 'Database Schema Setup', '2023-06-01', 100);
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, completion_percentage) VALUES (1002, 501, 102, 'API Endpoint Implementation', '2023-08-01', 50);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9001, 1001, 101, 'Initial phase completed successfully');
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (9002, 1002, 102, 'Blocked by external service');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (5001, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_assigned) VALUES (5002, 501, 102, 'Senior Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_token VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET phone_number = '555-0101', office_building = 'Building A', emergency_contact_name = 'Jane Smith', emergency_contact_phone = '555-0202' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0303', office_building = 'Building B', emergency_contact_name = 'Sarah Jones', emergency_contact_phone = '555-0404' WHERE emp_id = 102;
UPDATE projects SET status = 'IN_PROGRESS', estimated_cost = 75000.00, security_level = 2, tags = 'Database,Cloud' WHERE project_id = 501;
UPDATE departments SET parent_dept_id = NULL, fiscal_year_start = 2024, head_of_department = 'Manager Name', department_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE tasks SET estimated_hours = 40, actual_hours = 40, priority_level = 'HIGH', complexity_score = 8 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 120, actual_hours = 60, priority_level = 'MED', complexity_score = 5 WHERE task_id = 1002;
UPDATE task_comments SET visibility_level = 'INTERNAL', is_read = TRUE, sentiment_score = 0.9 WHERE comment_id = 9001;
UPDATE project_assignments SET allocation_percentage = 100, is_remote = TRUE, start_date = '2023-01-01' WHERE assignment_id = 5001;

SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT * FROM projects WHERE status = 'IN_PROGRESS';
SELECT * FROM tasks WHERE completion_percentage < 100;
SELECT * FROM task_comments ORDER BY created_at DESC;
SELECT * FROM project_assignments WHERE is_remote = TRUE;
SELECT e.first_name, e.last_name, p.project_name FROM employees e JOIN project_assignments pa ON e.emp_id = pa.emp_id JOIN projects p ON pa.project_id = p.project_id;
SELECT d.dept_name, count(e.emp_id) FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_name;
SELECT t.task_id, c.comment_text FROM tasks t LEFT JOIN task_comments c ON t.task_id = c.task_id;
SELECT project_id, sum(actual_hours) FROM tasks GROUP BY project_id;
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT * FROM projects WHERE estimated_cost > 50000;
SELECT * FROM departments WHERE budget < 1000000;
SELECT emp_id, salary FROM employees WHERE salary > 90000;
SELECT task_id, completion_percentage FROM tasks WHERE completion_percentage > 50;
SELECT comment_id FROM task_comments WHERE is_read = FALSE;
SELECT assignment_id FROM project_assignments WHERE allocation_percentage > 50;
SELECT dept_id, dept_name FROM departments WHERE is_active = TRUE;
SELECT * FROM projects WHERE tags LIKE '%Database%';