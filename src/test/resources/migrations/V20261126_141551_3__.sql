DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code CHAR(5)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    role_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('HR', 150000.00, 'Chicago', 'HR001');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, role_level) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 95000, 5);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, role_level) VALUES ('Bob', 'Jones', 'bob@example.com', 1, 85000, 4);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, start_date, end_date, status, priority) VALUES ('Beta', '2024-01-01', '2024-06-30', 'Planned', 2);
INSERT INTO project_members (project_id, emp_id, assigned_role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, assigned_role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Design DB', '2023-02-01', 40);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Implement API', '2023-03-01', 80);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Code Review', '2023-04-01', 20);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Research', '2024-02-01', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Requirements', '2024-02-15', 30);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Documentation', '2023-12-20', 15);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Deployment', '2023-12-25', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Budgeting', '2024-01-10', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Security Audit', '2023-11-01', 25);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'QA Testing', '2023-12-15', 40);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Kickoff', '2024-01-05', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Final Build', '2023-12-28', 8);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Resource Plan', '2024-01-20', 12);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Refactor', '2023-09-01', 50);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Migration', '2023-10-01', 60);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Stakeholder Call', '2024-02-20', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Integration', '2023-11-15', 35);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Backup Setup', '2023-08-01', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Log Setup', '2023-08-15', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Cache Setup', '2023-09-15', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Initial Report', '2024-03-01', 20);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Performance Test', '2023-12-01', 30);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Vendor Selection', '2024-03-15', 25);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Clean up', '2023-12-30', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Risk Analysis', '2024-04-01', 15);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'UI Polish', '2023-12-10', 20);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Compliance Review', '2024-04-15', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Final Meeting', '2023-12-29', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Final Report', '2024-05-01', 20);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Patch 1', '2024-01-05', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Patch 2', '2024-01-10', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Drafting', '2024-05-15', 10);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Approval', '2024-05-20', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Archive', '2024-01-15', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Release', '2024-06-01', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Post-mortem', '2024-01-20', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Wrap-up', '2024-06-15', 5);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Cleanup Files', '2024-01-22', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Review Meetings', '2024-06-20', 8);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Cleanup Logs', '2024-01-25', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Client Presentation', '2024-06-25', 4);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Project Close', '2024-06-30', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Shutdown', '2024-01-28', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Cleanup', '2024-01-29', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Cleanup', '2024-06-29', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Archive Docs', '2024-06-28', 2);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Final Cleanup', '2024-01-30', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Final Archive', '2024-06-30', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 2, 'Lockdown', '2024-01-31', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 1, 'Lockdown', '2024-06-30', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (1, 1, 'Signoff', '2024-02-01', 1);
INSERT INTO project_tasks (project_id, assigned_to, description, due_date, effort_hours) VALUES (2, 2, 'Signoff', '2024-07-01', 1)