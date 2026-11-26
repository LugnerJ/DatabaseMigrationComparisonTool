DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON project_tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1000000);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2022-05-15', 70000, 'Junior Dev');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1, 'Active');
INSERT INTO project_tasks (project_id, name, priority, due_date) VALUES (1, 'Audit legacy DB', 3, '2023-02-01');
INSERT INTO project_tasks (project_id, name, priority, due_date) VALUES (1, 'Set up AWS environment', 2, '2023-03-01');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Start by documenting all schemas');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Audit complete, found 50 tables');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'IAM roles configured');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HR', 200000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2021-11-20', 65000, 'HR Manager');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Annual Review', 'Perform staff evaluations', '2023-11-01', 3, 'Planning');
INSERT INTO project_tasks (project_id, name, priority, due_date) VALUES (2, 'Distribute survey', 1, '2023-11-15');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Please ensure confidentiality');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (3, 2, 'Lead');
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 4, '2019-06-01', 110000, 'CFO');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Budget Audit', 'End of year financial review', '2023-12-01', 4, 'Active');
INSERT INTO project_tasks (project_id, name, priority, due_date) VALUES (3, 'Review Q4 expenses', 3, '2023-12-20');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Focus on travel expenses');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 3, 'Lead');
INSERT INTO departments (name, code, budget) VALUES ('Sales', 'SLS', 400000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Adams', 'eve@company.com', 5, '2022-02-14', 80000, 'Sales Rep');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Client Outreach', 'Summer sale preparation', '2024-05-01', 1, 'Planning');
INSERT INTO project_tasks (project_id, name, priority, due_date) VALUES (4, 'Update lead list', 2, '2024-05-10');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Current lead list is outdated');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (5, 4, 'Member');
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 600000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Frank', 'Castle', 'frank@company.com', 6, '2020-08-01', 85000, 'Ops Manager');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Office Renovation', 'New desk installations', '2024-06-01', 6, 'Active');
INSERT INTO project_tasks (project_id, name, priority, due_date) VALUES (5, 'Buy desks', 1, '2024-06-05');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 6, 'Need to contact suppliers');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (6, 5, 'Lead');