DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS hr_admin;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200),
    deadline DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO project_manager;
GRANT SELECT ON employees, departments TO project_manager;
GRANT SELECT, INSERT ON employees, departments TO hr_admin;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Human Resources', 'Chicago', 100000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Marketing', 'London', 250000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Paris', 300000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Research', 'Tokyo', 750000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 60000, '2021-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 1, 85000, '2019-11-05');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 5, 110000, '2018-07-30');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (105, 'Edward', 'Norton', 'ed@company.com', 4, 70000, '2022-02-14');

INSERT INTO projects (project_id, title, deadline, manager_id, status) VALUES (10, 'Database Migration', '2024-12-31', 101, 'ACTIVE');
INSERT INTO projects (project_id, title, deadline, manager_id, status) VALUES (11, 'Market Expansion', '2025-06-01', 104, 'PLANNED');

INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date) VALUES (1001, 10, 'Schema design', 101, '2024-05-01');
INSERT INTO project_tasks (task_id, project_id, description, assigned_to, due_date) VALUES (1002, 10, 'Data migration', 103, '2024-06-01');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 10, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2, 10, 103, 'Developer');

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, created_at) VALUES (500, 1001, 'Initial draft completed', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id, created_at) VALUES (501, 1002, 'Started mapping tables', 103, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET middle_name = 'Ann' WHERE emp_id = 101;
UPDATE projects SET category = 'IT' WHERE project_id = 10;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE task_comments SET urgency_level = 2 WHERE comment_id = 500;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO department_name;

COMMENT ON TABLE employees IS 'Table storing core staff data';
COMMENT ON TABLE projects IS 'Active and historical project tracking';
COMMENT ON COLUMN employees.contact_email IS 'Primary communication channel';