DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS report_user_01;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);
CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    category_id INTEGER REFERENCES project_categories(category_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    start_date DATE,
    end_date DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_01;
GRANT SELECT ON departments TO report_user_01;
GRANT SELECT ON employees TO report_user_01;
GRANT SELECT ON projects TO report_user_01;
GRANT SELECT ON tasks TO report_user_01;
GRANT SELECT ON project_assignments TO report_user_01;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000, 1, 'Junior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 60000, 2, 'Coordinator');
INSERT INTO project_categories (category_id, category_name) VALUES (1, 'Development');
INSERT INTO project_categories (category_id, category_name) VALUES (2, 'Maintenance');
INSERT INTO projects (project_id, title, status, priority, category_id) VALUES (1001, 'Cloud Migration', 'Active', 1, 1);
INSERT INTO projects (project_id, title, status, priority, category_id) VALUES (1002, 'Security Audit', 'Active', 2, 2);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (5001, 1001, 'Setup Load Balancers', 101, 40);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (5002, 1001, 'Database Sharding', 102, 80);
INSERT INTO tasks (task_id, project_id, description, assigned_to, estimated_hours) VALUES (5003, 1002, 'Penetration Test', 101, 20);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 1001, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 1001, 102, 'Support');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (3, 1002, 101, 'Analyst');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_categories ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN emp_id TO id;
ALTER TABLE departments RENAME TO units;
ALTER TABLE units RENAME COLUMN dept_id TO id;
ALTER TABLE projects RENAME TO initiatives;
ALTER TABLE initiatives RENAME COLUMN project_id TO id;
ALTER TABLE tasks RENAME TO activity_log;
ALTER TABLE activity_log RENAME COLUMN task_id TO id;
ALTER TABLE project_assignments RENAME TO roster;
ALTER TABLE roster RENAME COLUMN assignment_id TO id;
ALTER TABLE project_categories RENAME TO tags;
ALTER TABLE tags RENAME COLUMN category_id TO id;