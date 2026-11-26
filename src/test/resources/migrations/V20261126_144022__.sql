DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON audit_logs TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 5000000);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 2000000);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 1000000);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building A', 3000000);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building D', 4000000);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', '2019-03-22', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', '2021-06-10', 2, 70000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Diana', 'Evans', 'diana@example.com', '2018-11-05', 3, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Edward', 'Brown', 'edward@example.com', '2022-02-20', 4, 80000);

INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'in-progress');
INSERT INTO projects (project_name, department_id, status) VALUES ('Brand Refresh', 2, 'planned');
INSERT INTO projects (project_name, department_id, status) VALUES ('Database Optimization', 1, 'in-progress');
INSERT INTO projects (project_name, department_id, status) VALUES ('Employee Survey', 3, 'completed');
INSERT INTO projects (project_name, department_id, status) VALUES ('Quarterly Audit', 4, 'planned');

INSERT INTO tasks (project_id, task_name, description, priority) VALUES (1, 'Setup AWS environment', 'Initial VPC and subnet setup', 1);
INSERT INTO tasks (project_id, task_name, description, priority) VALUES (1, 'Database migration', 'Migrate on-prem to RDS', 2);
INSERT INTO tasks (project_id, task_name, description, priority) VALUES (2, 'Design logos', 'Create new company logo assets', 3);
INSERT INTO tasks (project_id, task_name, description, priority) VALUES (3, 'Index optimization', 'Analyze slow queries', 1);
INSERT INTO tasks (project_id, task_name, description, priority) VALUES (5, 'Prepare tax docs', 'Gather financial statements', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 5, 'Auditor');

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Setup complete');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Working on permissions');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 3, 'Need brand guidelines');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (4, 1, 'Indices look good');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (5, 5, 'Waiting for invoices');

INSERT INTO project_assignments (employee_id, project_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage) VALUES (2, 1, 80);
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage) VALUES (3, 2, 50);
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage) VALUES (1, 3, 20);
INSERT INTO project_assignments (employee_id, project_id, allocation_percentage) VALUES (5, 5, 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'active';