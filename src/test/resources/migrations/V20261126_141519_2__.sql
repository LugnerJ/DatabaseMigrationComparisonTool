DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_emp_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', 1, '2020-01-10', 85000, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', 2, '2021-03-15', 75000, 'Designer');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 101);
INSERT INTO project_tasks VALUES (9001, 5001, 'Setup AWS', 'Configure VPC and subnets', 1, '2023-02-01');
INSERT INTO task_comments VALUES (1, 9001, 101, 'Initial setup looks good', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 5001, 101, 'Lead', 100);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (3, 'HR', 'Building C', 100000.00, 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (103, 'Bob', 'Brown', 'bob@company.com', 3, '2022-06-01', 60000, 'HR Manager');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, lead_emp_id) VALUES (5002, 'Internal Audit', '2023-06-01', '2023-09-01', 'Pending', 103);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date) VALUES (9002, 5002, 'Compliance Check', 'Review all employee files', 2, '2023-07-01');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 9002, 103, 'Need documents from IT');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 5002, 103, 'Auditor', 40);

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < '2023-06-01';
UPDATE project_tasks SET priority = 3 WHERE priority = 1;
UPDATE task_comments SET is_flagged = TRUE WHERE content LIKE '%urgent%';
UPDATE project_assignments SET hours_allocated = hours_allocated + 10 WHERE role_description = 'Lead';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, action) VALUES ('departments', 'UPDATE');
INSERT INTO audit_log (table_name, action) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, action) VALUES ('projects', 'DELETE');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Campus';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN comment_date SET DEFAULT CURRENT_TIMESTAMP;

INSERT INTO departments (dept_id, dept_name, location, budget, internal_code, phone_extension) VALUES (4, 'Sales', 'Building D', 300000.00, 'SLS-01', 'x101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'Alice', 'White', 'alice@company.com', 4, 90000, 'Sales Director');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, lead_emp_id, category) VALUES (5003, 'Annual Sales Plan', '2023-08-01', '2023-12-01', 'Active', 104, 'Strategic');
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, complexity_score) VALUES (9003, 5003, 'Market Analysis', 'Deep dive into Q3 trends', 1, '2023-08-15', 5);
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 9003, 104, 'Focus on global revenue');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 5003, 104, 'Lead', 80);