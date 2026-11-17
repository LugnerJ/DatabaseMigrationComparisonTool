DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_milestones TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@company.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jsmith@company.com', 2, 72000.00);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Infrastructure', '2023-01-01', 500000.00, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup database cluster', 3, 1);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Milestone 1', '2023-06-01');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial setup complete');
INSERT INTO project_assignments (emp_id, project_id, role_name) VALUES (1, 1, 'Lead');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

-- Adding dummy data to expand lines and structure
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Builder', 'bob@company.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Wonder', 'alice@company.com', 2, 60000.00);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Beta Integration', '2023-05-15', 250000.00, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'API development', 2, 3);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 3, 'Drafting API structure');

-- Finalizing structural operations
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(8, 2);
ALTER TABLE project_milestones ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);