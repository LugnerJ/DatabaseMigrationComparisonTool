DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;
DROP USER IF EXISTS report_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(id),
    priority_level INTEGER,
    client_name VARCHAR(255),
    tags TEXT[]
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;

CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments TO developer_role;
GRANT developer_role TO junior_dev_user;
GRANT analyst_role TO report_analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (name, code, budget) VALUES ('Research', 'RND', 750000.00);
INSERT INTO departments (name, code, budget) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('David', 'Davis', 'david@company.com', '2022-07-19', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Eve', 'Evans', 'eve@company.com', '2018-09-30', 4);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Frank', 'Franklin', 'frank@company.com', '2023-01-10', 5);

INSERT INTO projects (title, description, start_date, status) VALUES ('Cloud Migration', 'Moving servers to AWS', '2024-01-01', 'in-progress');
INSERT INTO projects (title, description, start_date, status) VALUES ('New Website', 'Redesigning the corporate site', '2024-02-01', 'planned');
INSERT INTO projects (title, description, start_date, status) VALUES ('HR Portal', 'New internal portal', '2024-03-01', 'planned');

INSERT INTO project_metadata (project_id, priority_level, client_name, tags) VALUES (1, 1, 'Internal', ARRAY['devops', 'cloud']);
INSERT INTO project_metadata (project_id, priority_level, client_name, tags) VALUES (2, 2, 'Marketing Dept', ARRAY['frontend', 'ux']);
INSERT INTO project_metadata (project_id, priority_level, client_name, tags) VALUES (3, 3, 'HR Dept', ARRAY['portal', 'internal']);

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline) VALUES (1, 'Setup VPC', 1, '2024-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline) VALUES (1, 'Database Migration', 2, '2024-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline) VALUES (2, 'Design Mockups', 4, '2024-04-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline) VALUES (3, 'Security Audit', 3, '2024-05-01 17:00:00');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup complete.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Still working on data mapping.', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Waiting for feedback.', 4);

INSERT INTO project_assignments (employee_id, project_id, allocation_percentage, start_date) VALUES (1, 1, 100, '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage, start_date) VALUES (2, 1, 50, '2024-01-01');
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage, start_date) VALUES (4, 2, 80, '2024-02-01');
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage, start_date) VALUES (3, 3, 100, '2024-03-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;