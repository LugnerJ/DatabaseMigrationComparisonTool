DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    hours_allocated INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 250000.00, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('Support', 100000.00, 'Denver');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Architect');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (3, 'David', 'Davis', 'david@company.com', 'Analyst');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (4, 'Eve', 'Wilson', 'eve@company.com', 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (5, 'Frank', 'Miller', 'frank@company.com', 'Scientist');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (6, 'Grace', 'Moore', 'grace@company.com', 'Accountant');
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (7, 'Hank', 'Taylor', 'hank@company.com', 'Support Lead');
INSERT INTO projects (name, status, owner_id) VALUES ('Alpha', 'Active', 1);
INSERT INTO projects (name, status, owner_id) VALUES ('Beta', 'Planning', 2);
INSERT INTO projects (name, status, owner_id) VALUES ('Gamma', 'Completed', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup DB', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Design Schema', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 2, 'Research Tech', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (3, 1, 'Bug Fixes', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started migration.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Schema looks good.');
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 2, 'Support', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 2, 'Lead', 120);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 1, 'Consultant', 20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_id SET DEFAULT nextval('departments_department_id_seq');
ALTER TABLE employees ALTER COLUMN employee_id SET DEFAULT nextval('employees_employee_id_seq');
ALTER TABLE projects ALTER COLUMN project_id SET DEFAULT nextval('projects_project_id_seq');
ALTER TABLE tasks ALTER COLUMN task_id SET DEFAULT nextval('tasks_task_id_seq');
ALTER TABLE task_comments ALTER COLUMN comment_id SET DEFAULT nextval('task_comments_comment_id_seq');
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('project_assignments_assignment_id_seq');