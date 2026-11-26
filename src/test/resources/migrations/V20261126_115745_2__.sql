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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, task_comments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Operations', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Research', 'Building E', 750000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 95000, 2);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-07-01', 68000, 3);
INSERT INTO employees VALUES (105, 'Edward', 'Norton', 'edward@company.com', '2018-05-12', 110000, 5);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'active', 101);
INSERT INTO projects VALUES (2, 'Data Warehouse', '2023-02-01', '2023-11-30', 'in_progress', 105);
INSERT INTO projects VALUES (3, 'HR Portal', '2023-06-01', '2024-01-15', 'planned', 103);
INSERT INTO projects VALUES (4, 'Budget Audit', '2023-09-01', '2023-12-01', 'active', 104);
INSERT INTO projects VALUES (5, 'Security Patching', '2023-10-01', '2023-10-31', 'active', 101);

INSERT INTO tasks VALUES (1, 1, 'Analyze existing architecture', 1, 101, '2023-02-01 17:00:00');
INSERT INTO tasks VALUES (2, 1, 'Provision AWS resources', 2, 102, '2023-03-01 17:00:00');
INSERT INTO tasks VALUES (3, 2, 'Design ETL pipelines', 3, 105, '2023-04-01 17:00:00');
INSERT INTO tasks VALUES (4, 3, 'Create employee self-service', 2, 103, '2023-08-01 17:00:00');
INSERT INTO tasks VALUES (5, 4, 'Verify 2022 financial records', 1, 104, '2023-10-01 17:00:00');

INSERT INTO task_comments VALUES (1, 1, 101, 'Architecture review complete.', '2023-01-20 10:00:00');
INSERT INTO task_comments VALUES (2, 2, 102, 'AWS setup in progress.', '2023-02-25 11:30:00');
INSERT INTO task_comments VALUES (3, 3, 105, 'ETL design document uploaded.', '2023-03-15 09:15:00');
INSERT INTO task_comments VALUES (4, 4, 103, 'Need requirement clarification.', '2023-07-05 14:00:00');
INSERT INTO task_comments VALUES (5, 5, 104, 'Audit logs under review.', '2023-09-20 16:45:00');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Project Lead');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Cloud Engineer');
INSERT INTO project_assignments VALUES (3, 2, 105, 'Data Architect');
INSERT INTO project_assignments VALUES (4, 3, 103, 'System Administrator');
INSERT INTO project_assignments VALUES (5, 4, 104, 'Financial Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE projects SET priority_level = 3 WHERE project_id = 3;
UPDATE projects SET priority_level = 1 WHERE project_id = 4;
UPDATE projects SET priority_level = 2 WHERE project_id = 5;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 120 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'FIN-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'OPS-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RES-01' WHERE department_id = 5;

UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 4;

COMMENT ON TABLE employees IS 'Contains all staff details';
COMMENT ON TABLE projects IS 'Tracks enterprise initiatives';
COMMENT ON COLUMN employees.salary IS 'Annual base salary';
COMMENT ON COLUMN projects.status IS 'Current lifecycle state';
COMMENT ON COLUMN tasks.priority IS 'Urgency of the task';

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_assigned ON tasks(assigned_to);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_comment_author ON task_comments(author_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_emp_email ON employees(email);