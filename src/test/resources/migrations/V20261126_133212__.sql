DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob.j@corp.com', '2021-03-22', 88000);
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (1, 'Alpha Migration', '2023-01-01', 'In Progress');
INSERT INTO projects (department_id, project_name, start_date, status) VALUES (2, 'Beta Campaign', '2023-02-15', 'Planned');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 1, 'Setup Database', 'Initialize Postgres 16', '2023-05-01');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date) VALUES (1, 2, 'Migration Scripting', 'Write migration files', '2023-06-01');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Database schema structure finalized');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Indices created for performance');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, middle_name, emergency_contact) VALUES (2, 'Charlie', 'Brown', 'charlie.b@corp.com', '2022-06-10', 70000, 'Ray', 'Lucy Van Pelt');
INSERT INTO projects (department_id, project_name, start_date, status, version_code) VALUES (2, 'Email Blast', '2023-08-01', 'Planned', 'V1.0');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, complexity_score) VALUES (2, 3, 'Draft Content', 'Create marketing copy', '2023-09-01', 5);
UPDATE employees SET salary = salary + 5000 WHERE role_name IS NULL;
UPDATE projects SET status = 'Completed' WHERE status = 'Finished';
UPDATE tasks SET completion_percentage = 100 WHERE due_date < CURRENT_DATE AND completion_percentage < 100;
DELETE FROM task_comments WHERE created_at < '2023-01-01';
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Content Strategist');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE location = 'New York';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Waiting for marketing approval');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
UPDATE employees SET home_address = '123 Main St' WHERE employee_id = 1;
UPDATE projects SET repository_url = 'https://github.com/company/alpha' WHERE project_id = 1;
UPDATE departments SET contact_email = 'eng-dept@corp.com' WHERE department_id = 1;
UPDATE departments SET contact_email = 'mkt-dept@corp.com' WHERE department_id = 2;
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, middle_name) VALUES (1, 'David', 'Miller', 'david.m@corp.com', '2023-01-10', 92000, 'John');
INSERT INTO projects (department_id, project_name, start_date, status, version_code) VALUES (1, 'Legacy Support', '2023-10-01', 'In Progress', 'LTS');
INSERT INTO tasks (project_id, assigned_to, title, description, due_date, complexity_score) VALUES (3, 4, 'Patch Bugs', 'Fix reported issues', '2023-12-01', 8);
UPDATE tasks SET audit_trail = 'Created by System' WHERE task_id > 0;
UPDATE employees SET role_name = 'Manager' WHERE employee_id = 1;
UPDATE employees SET role_name = 'Developer' WHERE employee_id = 2;
UPDATE employees SET role_name = 'Analyst' WHERE employee_id = 3;
UPDATE employees SET role_name = 'Developer' WHERE employee_id = 4;
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Software Engineer');