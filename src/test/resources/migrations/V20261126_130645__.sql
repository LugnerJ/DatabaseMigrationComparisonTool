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
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2019-11-05', 70000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (5002, 'Database Optimization', '2023-06-01', '2024-06-01', 102, 2);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (9001, 5001, 'Setup cloud environment', 101, '2023-02-01', 100);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (9002, 5001, 'Migrate existing nodes', 102, '2023-05-01', 50);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, completion_percentage) VALUES (9003, 5002, 'Analyze query performance', 102, '2023-08-01', 10);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 9001, 101, 'Initial setup complete.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (2, 9002, 102, 'Migration blocked by network.');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 5001, 101, 'Project Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 5001, 102, 'Engineer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 5002, 102, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;

UPDATE projects SET status = 'in-progress' WHERE project_id = 5001;
UPDATE projects SET status = 'planning' WHERE project_id = 5002;

UPDATE tasks SET severity = 'high' WHERE task_id = 9001;
UPDATE tasks SET severity = 'medium' WHERE task_id = 9002;
UPDATE tasks SET severity = 'low' WHERE task_id = 9003;

CREATE INDEX idx_employee_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_code VARCHAR(20);

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'SAL-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;

UPDATE projects SET budget_code = 'P-5001-A' WHERE project_id = 5001;
UPDATE projects SET budget_code = 'P-5002-B' WHERE project_id = 5002;

ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN active BOOLEAN DEFAULT TRUE;

UPDATE task_comments SET is_read = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET active = TRUE WHERE assignment_id = 1;

CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);

ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);

UPDATE projects SET category = 'IT Infrastructure' WHERE project_id = 5001;
UPDATE projects SET category = 'R&D' WHERE project_id = 5002;

UPDATE tasks SET category = 'DevOps' WHERE task_id = 9001;
UPDATE tasks SET category = 'DevOps' WHERE task_id = 9002;
UPDATE tasks SET category = 'Database' WHERE task_id = 9003;

GRANT SELECT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO analyst_user;

ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET manager_name = 'Alice Johnson' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Bob Miller' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Charlie Davis' WHERE department_id = 3;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 9001;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 9002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 9003;

CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_employees_email ON employees(email);