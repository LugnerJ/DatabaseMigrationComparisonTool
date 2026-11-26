DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS project_manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;

GRANT manager_role TO project_manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 95000, '2020-01-15');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 98000, '2019-03-22');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 2, 85000, '2021-06-10');

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-02-01', '2023-06-01', 'Planning', 103);

INSERT INTO tasks VALUES (1001, 501, 'Setup CI/CD', 1, 101, '2023-02-28 17:00:00');
INSERT INTO tasks VALUES (1002, 501, 'Provision Database', 2, 102, '2023-03-15 17:00:00');

INSERT INTO task_comments VALUES (1, 1001, 101, 'Initial setup complete.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (2, 1002, 102, 'Database schema finalized.', CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Lead Developer');
INSERT INTO project_assignments VALUES (2, 501, 102, 'Database Administrator');
INSERT INTO project_assignments VALUES (3, 502, 103, 'Marketing Coordinator');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES employees(employee_id);

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 101;
UPDATE projects SET priority_level = 1 WHERE project_id = 501;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET allocation_percentage = 100 WHERE assignment_id = 1;
UPDATE employees SET active = TRUE WHERE employee_id = 102;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 501;
UPDATE tasks SET completed = TRUE WHERE task_id = 1001;
UPDATE departments SET head_id = 101 WHERE department_id = 1;

INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP, 'SAL01', 103);
INSERT INTO employees VALUES (104, 'Alice', 'White', 'alice.white@corp.com', 2, 90000, '2022-01-01', 'Rose');
INSERT INTO projects VALUES (503, 'AI Integration', '2023-09-01', '2024-09-01', 'Proposed', 102, 2, 75000);
INSERT INTO tasks VALUES (1003, 501, 'Code Review', 1, 101, '2023-04-01 09:00:00', 10, FALSE);
INSERT INTO task_comments VALUES (3, 1001, 102, 'Waiting on security review.', CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments VALUES (4, 503, 104, 'Data Scientist', 100);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, middle_name, active) VALUES (105, 'Charlie', 'Green', 'charlie.green@corp.com', 3, 75000, '2023-01-01', 'Blue', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level, budget_estimate) VALUES (504, 'Database Optimization', '2023-05-01', '2023-07-01', 'Active', 102, 1, 20000);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, due_date, estimated_hours, completed) VALUES (1004, 504, 'Index Analysis', 1, 102, '2023-05-15 12:00:00', 20, FALSE);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, posted_at, is_flagged) VALUES (4, 1004, 102, 'Starting index cleanup.', CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, allocation_percentage) VALUES (5, 504, 102, 'Lead DBA', 50);