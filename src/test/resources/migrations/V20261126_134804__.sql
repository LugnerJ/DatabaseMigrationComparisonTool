DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    complexity_score INTEGER,
    estimated_hours NUMERIC(5, 2)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Building D');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'Senior Engineer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000.00, 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 'HR Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 110000.00, 'CFO');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 65000.00, 'Marketer');
INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2023-01-01', 'In Progress', 50000.00);
INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('New Website', 'Redesign user portal', '2023-02-15', 'Planned', 25000.00);
INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('Q1 Review', 'Audit financial reports', '2023-03-01', 'Completed', 10000.00);
INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('Marketing Campaign', 'Social media outreach', '2023-04-10', 'In Progress', 30000.00);
INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('Security Patch', 'Fix vulnerabilities', '2023-05-01', 'Planned', 5000.00);
INSERT INTO tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Setup VPC', 5, 20.00);
INSERT INTO tasks (project_id, title, complexity_score, estimated_hours) VALUES (1, 'Database Migration', 8, 40.00);
INSERT INTO tasks (project_id, title, complexity_score, estimated_hours) VALUES (2, 'Draft wireframes', 3, 15.00);
INSERT INTO tasks (project_id, title, complexity_score, estimated_hours) VALUES (3, 'Generate P&L statement', 7, 25.00);
INSERT INTO tasks (project_id, title, complexity_score, estimated_hours) VALUES (4, 'Ad spend analysis', 4, 10.00);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial phase started', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for production access', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Budget exceeded by 10 percent', 4);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_lead) VALUES (1, 1, 'Technical Lead', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_lead) VALUES (2, 2, 'UI Designer', FALSE);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_lead) VALUES (3, 4, 'Financial Lead', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_lead) VALUES (4, 5, 'Campaign Lead', TRUE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;
UPDATE projects SET target_audience = 'Internal Staff' WHERE project_id = 1;
UPDATE projects SET target_audience = 'Existing Clients' WHERE project_id = 2;
UPDATE projects SET target_audience = 'Board Members' WHERE project_id = 3;
UPDATE projects SET target_audience = 'General Public' WHERE project_id = 4;
UPDATE projects SET target_audience = 'IT Infrastructure' WHERE project_id = 5;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 3;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 4;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 5;
UPDATE departments SET manager_id = 1 WHERE dept_id = 1;
UPDATE departments SET manager_id = 3 WHERE dept_id = 2;
UPDATE departments SET manager_id = 4 WHERE dept_id = 3;
UPDATE departments SET manager_id = 5 WHERE dept_id = 4;
UPDATE departments SET manager_id = 2 WHERE dept_id = 5