DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS alice_db_user;
DROP USER IF EXISTS bob_db_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_location VARCHAR(255),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER alice_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_db_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects TO manager_role;
GRANT SELECT ON tasks, task_comments, project_assignments TO analyst_role;
GRANT manager_role TO alice_db_user;
GRANT analyst_role TO bob_db_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);

INSERT INTO departments (dept_id, dept_name, budget, internal_code) VALUES (1, 'Engineering', 500000.00, 'ENG-001');
INSERT INTO departments (dept_id, dept_name, budget, internal_code) VALUES (2, 'Sales', 250000.00, 'SLS-001');
INSERT INTO departments (dept_id, dept_name, budget, internal_code) VALUES (3, 'HR', 100000.00, 'HR-001');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 2, 'Bob', 'Jones', 'bob@company.com', 85000, 'Sales Manager');

INSERT INTO projects (project_id, project_name, status, client_name) VALUES (101, 'Migration Alpha', 'In Progress', 'Client X');
INSERT INTO projects (project_id, project_name, status, client_name) VALUES (102, 'Data Cleaning', 'Pending', 'Client Y');

INSERT INTO tasks (task_id, project_id, task_name, complexity_score) VALUES (1001, 101, 'Setup DB', 5);
INSERT INTO tasks (task_id, project_id, task_name, complexity_score) VALUES (1002, 101, 'Review Schemas', 8);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 1, 'Initial setup complete');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1002, 2, 'Still needs refinement');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, efficiency_rating) VALUES (1, 101, 1, 0.95);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, efficiency_rating) VALUES (2, 101, 2, 0.88);

ALTER TABLE employees ALTER COLUMN years_of_experience SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;

UPDATE employees SET remote_worker = TRUE WHERE emp_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 102;
UPDATE tasks SET priority = 3 WHERE task_id = 1001;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 1;
UPDATE project_assignments SET start_date = CURRENT_DATE WHERE assignment_id = 1;

ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE tasks RENAME COLUMN task_name TO name;
ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;

CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assign_proj ON project_assignments(project_id);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE projects ADD COLUMN internal_note TEXT;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;