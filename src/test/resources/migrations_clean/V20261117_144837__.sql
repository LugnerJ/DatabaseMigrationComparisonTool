DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_work_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_work_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE DEFAULT CURRENT_DATE,
    comments TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, INSERT ON TABLE project_tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_work_logs TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;
INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Setup VPC', 1, 2, '2023-02-01 17:00:00+00');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup looks good');
INSERT INTO task_work_logs (task_id, employee_id, hours_worked, comments) VALUES (1, 2, 8.5, 'Completed subnetting');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE task_work_logs ADD COLUMN verified BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building E', 200000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Operations', 'Building F', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.w@corp.com', 3, 75000);
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Q1 Marketing', 'Social media campaign', '2023-03-01', 2, 'Planning');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Internal Audit', 'Review finances', '2023-04-01', 2, 'Planning');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (2, 'Draft Content', 2, 1, '2023-03-15 12:00:00+00');
INSERT INTO task_work_logs (task_id, employee_id, hours_worked, comments) VALUES (2, 1, 4.0, 'Drafting initial posts');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Please focus on Twitter');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Network Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Consultant');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Checking VPC status again');
INSERT INTO task_work_logs (task_id, employee_id, hours_worked, comments) VALUES (1, 1, 2.0, 'Reviewing work');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'IAM Policies', 1, 2, '2023-02-15 17:00:00+00');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Hardware Refresh', 'Replace old laptops', '2023-05-01', 1, 'Not Started');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, deadline) VALUES (3, 'Vendor Outreach', 3, 1, '2023-05-15 17:00:00+00');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Need quotes from three vendors');
INSERT INTO task_work_logs (task_id, employee_id, hours_worked, comments) VALUES (3, 1, 3.5, 'Emailing vendors');
INSERT INTO task_work_logs (task_id, employee_id, hours_worked, comments) VALUES (2, 1, 5.0, 'Finalizing content calendar');