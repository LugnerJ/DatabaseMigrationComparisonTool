DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-05-15', 85000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (1, 1, 'Analyze Infrastructure', 1, '2023-02-01');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (2, 1, 'Setup VPC', 2, '2023-03-01');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (1, 1, 'Initial audit complete', '2023-01-15');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (2, 1, 2, 'Developer');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-06-01', 70000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (2, 'Employee Training', 'Annual training program', '2023-06-01', '2023-07-01', 'Planned');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (3, 2, 'Curriculum Design', 3, '2023-06-15');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (2, 2, 'Schedule fixed', '2023-05-20');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (3, 2, 3, 'Manager');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 4, '2022-02-10', 90000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (3, 'Summer Campaign', 'National marketing', '2023-07-01', '2023-09-01', 'Planned');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (4, 3, 'Draft Creatives', 1, '2023-07-15');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (3, 4, 'Waiting for assets', '2023-07-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (4, 3, 4, 'Lead');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Legal', 150000.00, 'Building E');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (5, 'Edward', 'Norton', 'ed@company.com', 5, '2020-03-01', 110000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (4, 'Compliance Review', 'Yearly legal review', '2023-10-01', '2023-11-01', 'Planned');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (5, 4, 'Review Contracts', 2, '2023-10-15');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (4, 5, 'Draft ready for review', '2023-10-10');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (5, 4, 5, 'Consultant');
INSERT INTO departments (department_id, name, budget, location) VALUES (6, 'IT', 400000.00, 'Building F');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (6, 'Frank', 'Castle', 'frank@company.com', 6, '2021-08-01', 95000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (5, 'Network Upgrade', 'Install fiber', '2023-08-01', '2023-10-01', 'Active');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (6, 5, 'Lay cables', 1, '2023-08-15');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (5, 6, 'Vendor contacted', '2023-08-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (6, 5, 6, 'Tech');
INSERT INTO departments (department_id, name, budget, location) VALUES (7, 'R&D', 800000.00, 'Building G');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (7, 'Grace', 'Hopper', 'grace@company.com', 7, '2015-01-01', 150000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (6, 'AI Research', 'Machine learning logic', '2023-01-01', '2024-01-01', 'Active');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (7, 6, 'Define Models', 1, '2023-02-01');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (6, 7, 'Core algorithm finished', '2023-01-20');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (7, 6, 7, 'Lead');
INSERT INTO departments (department_id, name, budget, location) VALUES (8, 'Finance', 250000.00, 'Building H');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (8, 'Hank', 'Pym', 'hank@company.com', 8, '2018-04-12', 120000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (7, 'Audit 2023', 'Financial audit', '2023-11-01', '2023-12-01', 'Planned');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (8, 7, 'Prepare Ledgers', 1, '2023-11-05');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (7, 8, 'Gathering records', '2023-11-02');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (8, 7, 8, 'Analyst');
INSERT INTO departments (department_id, name, budget, location) VALUES (9, 'Support', 150000.00, 'Building I');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (9, 'Ivy', 'Pepper', 'ivy@company.com', 9, '2022-09-01', 65000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (8, 'Support Portal', 'Update knowledge base', '2023-09-01', '2023-10-01', 'Planned');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (9, 8, 'Write Articles', 2, '2023-09-15');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (8, 9, 'Drafting FAQs', '2023-09-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (9, 8, 9, 'Support Lead');
INSERT INTO departments (department_id, name, budget, location) VALUES (10, 'Ops', 200000.00, 'Building J');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (10, 'Jack', 'Napier', 'jack@company.com', 10, '2020-11-01', 80000);
INSERT INTO projects (project_id, title, description, start_date, end_date, status) VALUES (9, 'Facility Renovation', 'Office refresh', '2023-12-01', '2024-02-01', 'Planned');
INSERT INTO tasks (task_id, project_id, title, priority, due_date) VALUES (10, 9, 'Paint walls', 3, '2023-12-15');
INSERT INTO task_comments (comment_id, task_id, content, created_at) VALUES (9, 10, 'Quote received', '2023-12-05');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role) VALUES (10, 9, 10, 'Coordinator');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500)