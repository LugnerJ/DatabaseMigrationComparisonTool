DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2000000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 80000);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Setup Servers', 'Provision new instances');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
INSERT INTO employees (first_name, last_name, email, department_id, salary, middle_name) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'Ray');
INSERT INTO projects (project_name, start_date, manager_id, status, internal_code) VALUES ('Brand Awareness', '2023-05-01', 2, 'Planning', 'MKT-001');
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Social Media', 'Create campaign assets', 40);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (1, 'Initial server setup complete', 2, 'public');
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 1, 120000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Norton', 'ed@company.com', 2, 65000);
INSERT INTO projects (project_name, start_date, manager_id, status, internal_code) VALUES ('API Gateway', '2023-06-01', 3, 'Active', 'ENG-002');
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (3, 'Auth Implementation', 'Integrate OIDC', 80);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (3, 'Need review on OAuth scopes', 3, 'internal');
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (3, 3, 'Project Manager', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (3, 4, 'Intern', FALSE);
INSERT INTO departments (name, location, budget, phone_number) VALUES ('HR', 'Chicago', 1000000, '555-0101');
INSERT INTO departments (name, location, budget, phone_number) VALUES ('Sales', 'Austin', 3000000, '555-0202');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Castle', 'frank@company.com', 3, 50000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Gina', 'Linetti', 'gina@company.com', 4, 70000);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Database Tuning', 'Optimize indices', 20);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Email Blast', 'Send Q3 newsletter', 10);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (2, 'Approved by Marketing', 4, 'public');
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (4, 'Needs more index analysis', 1, 'internal');
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (2, 4, 'Coordinator', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (2, 5, 'Assistant', FALSE);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Pym', 'hank@company.com', 1, 150000);
INSERT INTO projects (project_name, start_date, manager_id, status, internal_code) VALUES ('Quantum Research', '2023-08-01', 6, 'Research', 'ENG-003');
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (4, 'Lab Setup', 'Organize inventory', 100);
INSERT INTO task_comments (task_id, comment_text, author_id, visibility_level) VALUES (5, 'Inventory checked', 6, 'private');
INSERT INTO project_assignments (project_id, employee_id, role, is_lead) VALUES (4, 6, 'Researcher', TRUE);