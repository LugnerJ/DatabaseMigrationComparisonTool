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
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('IT', 'Building B', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 95000, 'Senior Architect');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 70000, 'Analyst');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'White', 'bwhite@corp.com', 3, 60000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Green', 'cgreen@corp.com', 5, 80000, 'SysAdmin');

INSERT INTO projects (project_name, priority, manager_id, status) VALUES ('Cloud Migration', 1, 1, 'in-progress');
INSERT INTO projects (project_name, priority, manager_id, status) VALUES ('Website Redesign', 2, 2, 'planned');
INSERT INTO projects (project_name, priority, manager_id, status) VALUES ('Annual Audit', 3, 4, 'in-progress');

INSERT INTO tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 'Setup AWS', 5);
INSERT INTO tasks (project_id, assigned_to, task_name, complexity_score) VALUES (1, 5, 'Configure Network', 4);
INSERT INTO tasks (project_id, assigned_to, task_name, complexity_score) VALUES (2, 3, 'Draft UI', 3);
INSERT INTO tasks (project_id, assigned_to, task_name, complexity_score) VALUES (3, 4, 'Review Docs', 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 5, 'VPC peering pending');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Mockups finished');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Support', 'Building D', 150000.00, 'SUPP');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title, phone_number) VALUES ('Eve', 'Black', 'eblack@corp.com', 4, 65000, 'Recruiter', '555-0101');
INSERT INTO projects (project_name, priority, manager_id, status, description) VALUES ('Security Audit', 1, 1, 'planned', 'Full network audit');
INSERT INTO tasks (project_id, assigned_to, task_name, complexity_score, severity_level) VALUES (4, 5, 'Patch firewall', 5, 'High');
INSERT INTO task_comments (task_id, author_id, content, is_read) VALUES (5, 1, 'Urgent action required', TRUE);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date) VALUES (1, 1, 'Lead', 40, '2023-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date) VALUES (1, 5, 'Support', 20, '2023-01-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date) VALUES (2, 3, 'Lead', 30, '2023-02-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date) VALUES (3, 4, 'Lead', 10, '2023-03-01');
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, start_date) VALUES (4, 5, 'Technical Lead', 25, '2023-04-01');