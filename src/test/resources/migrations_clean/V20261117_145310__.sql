DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INT REFERENCES departments(dept_id),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    description TEXT,
    priority INT,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA-05', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 1, 'alice.s@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 1, 'bob.j@corp.com', '2021-03-22', 75000.00);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2024-01-01', 'ACTIVE', 101);
INSERT INTO tasks VALUES (1001, 500, 102, 'Setup S3 Buckets', 1, '2023-06-01 12:00:00');
INSERT INTO task_comments VALUES (9001, 1001, 102, 'Almost complete.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 500, 102, 'Lead Developer', 160);

ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN date_assigned DATE;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DEFAULT 'General';

-- Complex cleanup or maintenance placeholder operations
DELETE FROM task_comments WHERE comment_text = '';
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE tasks SET priority = 1 WHERE deadline < CURRENT_TIMESTAMP;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_TIMESTAMP;
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (9002, 1001, 101, 'Reviewing', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (9003, 1001, 101, 'Approved', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 500, 101, 'Manager', 40);
DELETE FROM task_comments WHERE comment_id = 9002;
UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE departments SET internal_code = 'ENG-001' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE dept_id = 2;
UPDATE projects SET complexity_level = 5 WHERE project_id = 500;
UPDATE project_assignments SET date_assigned = CURRENT_DATE WHERE assignment_id = 1;
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 2, 'c.brown@corp.com', '2022-05-10', 60000.00);
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 1001;
UPDATE employees SET salary = 90000.00 WHERE emp_id = 101;
INSERT INTO tasks (task_id, project_id, assigned_to, description, priority, deadline) VALUES (1002, 500, 103, 'Design Logo', 2, '2023-12-01 09:00:00');
DELETE FROM project_assignments WHERE assignment_id = 2;
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 500, 103, 'Designer', 80);
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 1002;
UPDATE projects SET status = 'IN_PROGRESS' WHERE status = 'ACTIVE';
UPDATE task_comments SET is_flagged = TRUE WHERE author_id = 102;
UPDATE departments SET budget = 600000.00 WHERE dept_id = 1;
UPDATE employees SET middle_name = 'Lee' WHERE emp_id = 102;
UPDATE tasks SET description = 'Update S3 Buckets Documentation' WHERE task_id = 1001;
UPDATE task_comments SET comment_text = 'Fixed minor bug in configuration.' WHERE comment_id = 9003;
INSERT INTO tasks (task_id, project_id, assigned_to, description, priority, deadline) VALUES (1003, 500, 101, 'Management Review', 1, '2023-12-15 17:00:00');
UPDATE projects SET complexity_level = 7 WHERE project_id = 500;
UPDATE employees SET email = 'alice.l.smith@corp.com' WHERE emp_id = 101;
UPDATE project_assignments SET date_assigned = '2023-02-01' WHERE assignment_id = 3;
UPDATE employees SET salary = 65000.00 WHERE emp_id = 103;
UPDATE tasks SET priority = 2 WHERE task_id = 1002;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 9003;
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 500;
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (9004, 1003, 101, 'Project finalized.', CURRENT_TIMESTAMP);
UPDATE projects SET end_date = CURRENT_DATE WHERE project_id = 500;
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 1003;
UPDATE employees SET last_name = 'Doe' WHERE emp_id = 103;
UPDATE project_assignments SET hours_allocated = 90 WHERE assignment_id = 3;
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 9001;
UPDATE tasks SET description = 'Submit final report' WHERE task_id = 1003;
UPDATE projects SET complexity_level = 8 WHERE project_id = 500;
UPDATE employees SET email = 'charlie.doe@corp.com' WHERE emp_id = 103;
UPDATE task_comments SET comment_text = 'Waiting for final approval.' WHERE comment_id = 9004;
UPDATE tasks SET priority = 1 WHERE task_id = 1003;
UPDATE departments SET dept_name = 'Core Engineering' WHERE dept_id = 1;
UPDATE projects SET status = 'CLOSED' WHERE project_id = 500;
UPDATE employees SET salary = 68000.00 WHERE emp_id = 103;
UPDATE task_comments SET created_at = CURRENT_TIMESTAMP WHERE comment_id = 9004;
UPDATE project_assignments SET role_description = 'Senior Designer' WHERE assignment_id = 3;
UPDATE tasks SET deadline = CURRENT_TIMESTAMP WHERE task_id = 1003;
UPDATE projects SET project_name = 'Cloud Infrastructure Migration' WHERE project_id = 500;
UPDATE employees SET middle_name = 'James' WHERE emp_id = 103;
UPDATE departments SET internal_code = 'C-ENG-001' WHERE dept_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 9004;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_id = 1003;
UPDATE projects SET complexity_level = 9 WHERE project_id = 500;
UPDATE employees SET email = 'c.j.doe@corp.com' WHERE emp_id = 103;
UPDATE project_assignments SET date_assigned = '2023-02-10' WHERE assignment_id = 3;
UPDATE departments SET budget = 560000.00 WHERE dept_id = 1;
UPDATE task_comments SET comment_text = 'Archived task comments.' WHERE comment_id = 9004;