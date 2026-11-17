DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER,
    category VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'Chicago', 150000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Marketing', 'San Francisco', 300000);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Sales', 'Austin', 250000);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Research', 'Boston', 750000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'asmith@company.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bjones@company.com', 1, '2021-03-22', 85000, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'cbrown@company.com', 3, '2019-11-02', 70000, 'Designer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (104, 'Diana', 'Prince', 'dprince@company.com', 2, '2022-05-10', 75000, 'HR Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (105, 'Edward', 'Norton', 'enorton@company.com', 5, '2018-08-30', 110000, 'Researcher');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, category) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active', 1, 'Infrastructure');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, category) VALUES (2, 'New Website', '2023-02-01', '2023-06-01', 103, 'Completed', 2, 'Web');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority, category) VALUES (3, 'AI Research', '2023-06-01', '2024-06-01', 105, 'Active', 1, 'Research');
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, completed_percentage) VALUES (1001, 1, 'Setup AWS', 'Configure IAM roles', 101, '2023-02-01', 40, 100);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, completed_percentage) VALUES (1002, 1, 'Database Migration', 'Migrate on-prem to RDS', 102, '2023-05-01', 120, 50);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, completed_percentage) VALUES (1003, 2, 'UI Design', 'Design landing page', 103, '2023-03-15', 60, 100);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, completed_percentage) VALUES (1004, 3, 'Model Training', 'Train NLP model', 105, '2023-10-01', 300, 25);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to, due_date, estimated_hours, completed_percentage) VALUES (1005, 3, 'Literature Review', 'Study papers', 105, '2023-08-01', 80, 80);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'AWS environment initialized successfully');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1002, 102, 'Migration script is currently testing');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1003, 103, 'Final design approved by stakeholders');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (4, 1005, 105, 'Found some interesting new architectures');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (1, 101, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (2, 102, 1, 'Backend Developer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (3, 103, 2, 'UI Designer');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (4, 105, 3, 'Research Lead');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (5, 101, 3, 'System Advisor');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (6, 104, 2, 'HR Liaison');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (7, 102, 3, 'Support Dev');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (8, 104, 1, 'HR Advisor');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (9, 101, 2, 'Consultant');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role_description) VALUES (10, 103, 3, 'Consultant');
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(250);
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_tasks ALTER COLUMN completed_percentage SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;