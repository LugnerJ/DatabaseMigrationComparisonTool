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
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(50),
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
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date DATE,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(emp_id),
    created_on TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Berlin', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Munich', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Frankfurt', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 92000, 'Team Lead');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', 2, '2019-11-05', 65000, 'Recruiter');

INSERT INTO projects VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 50000, 102);
INSERT INTO projects VALUES (502, 'Cloud Transition', '2023-06-01', '2024-06-01', 75000, 102);

INSERT INTO tasks VALUES (1001, 501, 'Cleanup legacy data schemas', 1, '2023-05-20', 'In Progress');
INSERT INTO tasks VALUES (1002, 501, 'Implement new indexing strategy', 2, '2023-06-15', 'Pending');
INSERT INTO tasks VALUES (1003, 502, 'Setup AWS environment', 1, '2023-07-01', 'Planned');

INSERT INTO task_comments VALUES (9001, 1001, 'Initial cleanup started', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 1001, 'Archiving old records', 101, CURRENT_TIMESTAMP);

INSERT INTO project_assignments VALUES (1, 501, 101, 'Backend Developer', '2023-01-02');
INSERT INTO project_assignments VALUES (2, 501, 102, 'Project Manager', '2023-01-02');
INSERT INTO project_assignments VALUES (3, 502, 101, 'Cloud Architect', '2023-06-02');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'FIN-01' WHERE dept_id = 3;

UPDATE employees SET phone_number = '+49-123-456789' WHERE emp_id = 101;
UPDATE employees SET phone_number = '+49-987-654321' WHERE emp_id = 102;
UPDATE employees SET phone_number = '+49-555-0199' WHERE emp_id = 103;

UPDATE projects SET priority_level = 1 WHERE project_id = 501;
UPDATE projects SET priority_level = 2 WHERE project_id = 502;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE tasks SET estimated_hours = 120 WHERE task_id = 1003;

UPDATE task_comments SET is_private = TRUE WHERE comment_id = 9002;

UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE assignment_id = 3;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;

GRANT manager_role TO analyst_user;