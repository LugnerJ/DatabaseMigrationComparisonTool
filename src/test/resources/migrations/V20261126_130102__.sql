DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary INT,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INT,
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    status VARCHAR(50),
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 90000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-02-15', 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-05-10', 65000, 'Marketer');
INSERT INTO projects (title, description, start_date, end_date, budget, manager_id) VALUES ('Migration Alpha', 'Database upgrade project', '2023-01-01', '2023-12-31', 100000, 1);
INSERT INTO projects (title, description, start_date, end_date, budget, manager_id) VALUES ('Website Refresh', 'UI redesign', '2023-06-01', '2023-09-01', 50000, 2);
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (1, 'Setup Cluster', 1, 'In Progress', '2023-07-01');
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (1, 'Schema Design', 1, 'Completed', '2023-06-15');
INSERT INTO project_tasks (project_id, title, priority, status, deadline) VALUES (2, 'Logo Design', 2, 'Pending', '2023-07-15');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Cluster configuration is almost done.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Need more resources for the primary node.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Schema looks solid.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Lead');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN salary TYPE INT;
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(500);
UPDATE employees SET salary = salary + 1000 WHERE job_title = 'Lead Dev';
UPDATE projects SET budget = budget + 5000 WHERE title LIKE 'Migration%';
DELETE FROM task_comments WHERE content LIKE '%delete me%';
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building D', 300000, 'SLS');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Research', 'Building E', 600000, 'RSH');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('David', 'Miller', 'david@company.com', 3, '2022-01-20', 55000, 'HR Assistant');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2021-11-12', 85000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Frank', 'Wilson', 'frank@company.com', 5, '2020-08-30', 95000, 'Lead Researcher');
UPDATE employees SET middle_name = 'James' WHERE first_name = 'Bob';
UPDATE employees SET middle_name = 'Marie' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Eve';
UPDATE projects SET is_confidential = TRUE WHERE title = 'Migration Alpha';
UPDATE projects SET is_confidential = FALSE WHERE title = 'Website Refresh';
UPDATE project_tasks SET description = 'Configure node instances' WHERE title = 'Setup Cluster';
UPDATE project_tasks SET description = 'Finalize tables' WHERE title = 'Schema Design';
UPDATE project_tasks SET description = 'Choose vector assets' WHERE title = 'Logo Design';
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 2, 'Contributor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 3, 'Auditor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 5, 'Consultant');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Working on the vectors now.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Schema migration script is finalized.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Waiting on infrastructure team approval.');
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
UPDATE employees SET status = 'Active';
ALTER TABLE projects ADD COLUMN priority_level INT;
UPDATE projects SET priority_level = 1 WHERE budget > 75000;
UPDATE projects SET priority_level = 2 WHERE budget <= 75000;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
UPDATE project_tasks SET estimated_hours = 20 WHERE title = 'Setup Cluster';
UPDATE project_tasks SET estimated_hours = 10 WHERE title = 'Schema Design';
UPDATE project_tasks SET estimated_hours = 15 WHERE title = 'Logo Design';
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET is_lead = TRUE WHERE role = 'Lead';
UPDATE project_assignments SET is_lead = FALSE WHERE role != 'Lead';