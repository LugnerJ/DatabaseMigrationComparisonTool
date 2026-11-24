DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL UNIQUE,
    headquarters_city TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    status TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
INSERT INTO departments (name, code, headquarters_city, budget_allocation) VALUES ('Engineering', 'ENG', 'Berlin', 5000000.00);
INSERT INTO departments (name, code, headquarters_city, budget_allocation) VALUES ('Marketing', 'MKT', 'Paris', 2500000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (title, description, start_date, deadline, priority, status) VALUES ('Cloud Migration', 'Migrate infrastructure to cloud', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Setup VPC', 40);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'IAM Configuration', 20);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Security Engineer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'VPC base routing is configured.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Reviewing access policies now.');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 2, 75000);
INSERT INTO projects (title, description, start_date, deadline, priority, status) VALUES ('Campaign 2024', 'Annual brand awareness', '2024-01-01', '2024-06-30', 2, 'Planning');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 3, 'Draft Content', 100);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'Ad Spend Analysis', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Content Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Analyst');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Content draft is ready for review.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Need historical spend data.');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Blue', 'diana.blue@corp.com', 2, 68000);
INSERT INTO projects (title, description, start_date, deadline, priority, status) VALUES ('Internal Portal', 'Employee HR system', '2023-06-01', '2024-01-01', 3, 'Active');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (3, 5, 'Frontend Dashboard', 120);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (3, 6, 'HR API Integration', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 5, 'Fullstack Dev');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 6, 'UX Designer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Dashboard skeleton complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 6, 'Integration in testing phase.');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Edward', 'Black', 'edward.black@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Fiona', 'Gray', 'fiona.gray@corp.com', 1, 98000);
INSERT INTO projects (title, description, start_date, deadline, priority, status) VALUES ('Database Audit', 'Security and performance review', '2023-11-01', '2023-12-01', 1, 'Active');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (4, 7, 'SQL Injection test', 40);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (4, 8, 'Performance indexing', 60);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 7, 'Lead Security');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 8, 'DBA');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 7, 'No vulnerabilities found.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 8, 'Indexes applied to high-traffic tables.');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('George', 'Yellow', 'george.yellow@corp.com', 2, 72000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hannah', 'Pink', 'hannah.pink@corp.com', 2, 69000);
INSERT INTO projects (title, description, start_date, deadline, priority, status) VALUES ('Brand Refresh', 'New logo and colors', '2024-02-01', '2024-05-01', 2, 'Planning');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (5, 9, 'Brand guidelines', 30);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (5, 10, 'Graphic assets', 70);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 9, 'Art Director');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 10, 'Graphic Designer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 9, 'Guidelines drafted.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (10, 10, 'Vector assets finished.');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity TEXT;
ALTER TABLE departments ADD COLUMN office_address TEXT;
ALTER TABLE tasks ALTER COLUMN severity SET DEFAULT 'Medium';
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';