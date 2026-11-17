DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_manager;
DROP ROLE IF EXISTS app_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (name, code, budget) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 75000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 65000.00);
INSERT INTO projects (title, description, status, priority) VALUES ('Cloud Migration', 'Migrate all services to AWS', 'active', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Office Renovation', 'Redesign headquarters', 'planned', 3);
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 1, 'Analyze Infrastructure', 'Deep dive into current servers');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 2, 'Design VPC', 'Setup network topology');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial assessment completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Reviewing the proposal next week');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Cloud Engineer');
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-06-01', 70000.00);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1 AND end_date IS NOT NULL;
UPDATE tasks SET is_completed = TRUE WHERE title LIKE 'Analyze%';
DELETE FROM task_comments WHERE content = 'Remove this';
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Everything looks good.');
INSERT INTO projects (title, description, status) VALUES ('Security Audit', 'Review current security posture', 'planned');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (3, 3, 'Patch Management', 'Update all internal systems');
UPDATE employees SET metadata_info = 'High performer' WHERE salary > 80000;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'HR Liaison');
UPDATE tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0103' WHERE first_name = 'Charlie';
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Audit scheduled for Q4');
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
UPDATE employees SET manager_id = 1 WHERE department_id = 1 AND first_name != 'Alice';
ALTER TABLE departments ADD COLUMN location TEXT;
UPDATE departments SET location = 'New York' WHERE code = 'ENG';
UPDATE departments SET location = 'London' WHERE code = 'HR';
UPDATE departments SET location = 'Tokyo' WHERE code = 'FIN';
UPDATE departments SET location = 'Berlin' WHERE code = 'MKT';
INSERT INTO projects (title, description) VALUES ('Global Expansion', 'Opening new offices in APAC');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (4, 4, 'Market Research', 'Competitor analysis');
UPDATE tasks SET estimated_hours = 120 WHERE id = 4;
UPDATE projects SET priority = 2 WHERE title = 'Security Audit';
UPDATE task_comments SET edited = TRUE WHERE content LIKE '%Q4%';
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Edward', 'Norton', 'ed@company.com', '2023-01-10', 95000.00);
UPDATE employees SET manager_id = 1 WHERE first_name = 'Edward';
UPDATE employees SET metadata_info = 'Consultant' WHERE first_name = 'Edward';
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'Regional Lead');
UPDATE projects SET category = 'Operations' WHERE id = 1;
UPDATE projects SET category = 'Facilities' WHERE id = 2;
UPDATE projects SET category = 'IT' WHERE id = 3;
UPDATE projects SET category = 'Business' WHERE id = 4;
UPDATE tasks SET estimated_hours = 10 WHERE id = 3;
UPDATE departments SET internal_notes = 'High priority' WHERE code = 'ENG';
UPDATE departments SET internal_notes = 'Sensitive' WHERE code = 'FIN';
UPDATE employees SET phone_number = '555-9999' WHERE email = 'diana@company.com';
UPDATE employees SET phone_number = '555-8888' WHERE email = 'ed@company.com';
UPDATE tasks SET is_completed = TRUE WHERE title = 'Market Research' AND id = 4;
UPDATE projects SET status = 'active' WHERE id = 3;
UPDATE projects SET status = 'active' WHERE id = 4;
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Research completed successfully');
UPDATE task_comments SET edited = TRUE WHERE task_id = 4;
UPDATE employees SET is_active = FALSE WHERE email = 'bob@company.com';
UPDATE projects SET priority = 5 WHERE title = 'Office Renovation';
UPDATE departments SET budget = budget * 1.10 WHERE location = 'Tokyo';
UPDATE tasks SET title = 'Security Patching' WHERE id = 3;
UPDATE projects SET description = 'Opening new offices in APAC and EMEA' WHERE id = 4;
UPDATE employees SET salary = 98000 WHERE email = 'ed@company.com';
UPDATE tasks SET description = 'Update all systems with the latest CVE patches' WHERE id = 3;
UPDATE departments SET internal_notes = 'Under review' WHERE location = 'Berlin';
UPDATE project_assignments SET is_primary = FALSE WHERE employee_id = 3 AND project_id = 2;
UPDATE tasks SET estimated_hours = 60 WHERE id = 3;
UPDATE projects SET end_date = '2024-12-31' WHERE title = 'Global Expansion';
UPDATE employees SET salary = salary + 2000 WHERE hire_date < '2021-01-01';
UPDATE tasks SET is_completed = FALSE WHERE title = 'Patch Management';
UPDATE task_comments SET content = 'Pending validation' WHERE task_id = 3;
UPDATE projects SET priority = 1 WHERE title = 'Global Expansion';
UPDATE employees SET manager_id = NULL WHERE first_name = 'Alice';
UPDATE projects SET status = 'on-hold' WHERE id = 2;
UPDATE departments SET budget = 600000 WHERE code = 'ENG';
UPDATE employees SET salary = 90000 WHERE first_name = 'Alice';
UPDATE tasks SET title = 'VPC Network Setup' WHERE id = 2;
UPDATE task_comments SET edited = FALSE WHERE task_id = 1;
UPDATE projects SET description = 'Internal redecoration' WHERE id = 2;
UPDATE departments SET internal_notes = 'None' WHERE code = 'HR';
UPDATE employees SET phone_number = '555-1234' WHERE first_name = 'Charlie';
UPDATE projects SET category = 'Internal' WHERE id = 2;
UPDATE tasks SET estimated_hours = 20 WHERE id = 1;
UPDATE employees SET is_active = TRUE WHERE email = 'bob@company.com';
UPDATE projects SET priority = 4 WHERE title = 'Office Renovation'