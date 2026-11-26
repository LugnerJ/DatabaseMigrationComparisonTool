DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS auditor_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    access_level INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-05-15');
INSERT INTO company_departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha Phase', 'In Progress', 1);
INSERT INTO project_tasks (task_description, is_completed) VALUES ('Design Database', FALSE);
INSERT INTO task_comments (comment_text) VALUES ('Initial architecture review.');
INSERT INTO project_assignments (role_description, access_level) VALUES ('Lead Developer', 5);

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-02-10');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('David', 'Wilson', 'david@company.com', '2023-03-20');
INSERT INTO company_departments (dept_name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta Phase', 'Planned', 2);
INSERT INTO project_tasks (task_description, is_completed) VALUES ('Build Landing Page', FALSE);
INSERT INTO task_comments (comment_text) VALUES ('Drafting wireframes.');
INSERT INTO project_assignments (role_description, access_level) VALUES ('Consultant', 2);

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', '2021-08-30');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Frank', 'Miller', 'frank@company.com', '2020-11-12');
INSERT INTO company_departments (dept_name, budget) VALUES ('HR', 100000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Gamma Phase', 'On Hold', 3);
INSERT INTO project_tasks (task_description, is_completed) VALUES ('Setup Payroll', FALSE);
INSERT INTO task_comments (comment_text) VALUES ('Reviewing compliance.');
INSERT INTO project_assignments (role_description, access_level) VALUES ('Manager', 3);

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Grace', 'Taylor', 'grace@company.com', '2023-01-05');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Hank', 'Anderson', 'hank@company.com', '2022-09-15');
INSERT INTO company_departments (dept_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Delta Phase', 'Completed', 1);
INSERT INTO project_tasks (task_description, is_completed) VALUES ('Optimize Pipeline', TRUE);
INSERT INTO task_comments (comment_text) VALUES ('Results verified.');
INSERT INTO project_assignments (role_description, access_level) VALUES ('Analyst', 1);

INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Ivy', 'Thomas', 'ivy@company.com', '2021-04-20');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jack', 'White', 'jack@company.com', '2023-06-01');
INSERT INTO company_departments (dept_name, budget) VALUES ('Operations', 400000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Epsilon Phase', 'In Progress', 4);
INSERT INTO project_tasks (task_description, is_completed) VALUES ('Supply Chain Audit', FALSE);
INSERT INTO task_comments (comment_text) VALUES ('Audit in progress.');
INSERT INTO project_assignments (role_description, access_level) VALUES ('Auditor', 4);