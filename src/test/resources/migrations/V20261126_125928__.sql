DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Berlin');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 90000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 95000, 'DevOps Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Alice', 'Johnson', 'alice.j@company.com', '2019-06-10', 60000, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Bob', 'Brown', 'bob.b@company.com', '2022-09-01', 75000, 'Marketing Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Charlie', 'Davis', 'charlie.d@company.com', '2023-01-12', 70000, 'Sales Rep');

INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-05-01', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Employee Portal', 'New HR management portal', '2023-06-15', 3);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Global Marketing', 'Q3 campaign', '2023-07-01', 4);

INSERT INTO tasks (project_id, assigned_to, title, priority, status, due_date) VALUES (1, 1, 'Setup VPC', 1, 'In Progress', '2023-12-01');
INSERT INTO tasks (project_id, assigned_to, title, priority, status, due_date) VALUES (1, 2, 'Containerize App', 2, 'Open', '2023-12-15');
INSERT INTO tasks (project_id, assigned_to, title, priority, status, due_date) VALUES (2, 3, 'Draft Requirements', 3, 'Completed', '2023-08-01');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started working on network config.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Need access to repo.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Systems Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Product Owner');

INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('tasks', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, action_type, performed_by) VALUES ('employees', 'INSERT', 'admin_user');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN query_detail TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50)