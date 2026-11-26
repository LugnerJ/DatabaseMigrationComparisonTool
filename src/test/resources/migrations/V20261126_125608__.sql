DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    budget NUMERIC(20, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    description TEXT,
    hours_estimated INTEGER,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_categories TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN approved_by_emp_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'NYC-01');
INSERT INTO departments VALUES (2, 'Marketing', 'LON-02');
INSERT INTO departments VALUES (3, 'Human Resources', 'TOK-03');

INSERT INTO project_categories VALUES (10, 'Infrastructure', 5);
INSERT INTO project_categories VALUES (20, 'Research', 3);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);

INSERT INTO projects VALUES (500, 'Cloud Migration', 10, 50000.00, '2023-01-01', '2023-12-31', 'Active', 8, 'CM-2023');

INSERT INTO project_tasks VALUES (1, 500, 101, 'Setup DB', 'Initialize primary instance', 40, 'In Progress', 10, '2023-06-01 09:00:00');

INSERT INTO project_assignments VALUES (1, 101, 500, 'Lead Architect', 100);

UPDATE employees SET salary = 95000.50 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 500;
DELETE FROM task_comments WHERE comment_id = -1;
DELETE FROM project_assignments WHERE assignment_id = -1;