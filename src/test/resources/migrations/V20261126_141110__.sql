DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT,
    budget_limit NUMERIC(15, 2),
    head_count_limit INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    employment_date DATE NOT NULL,
    salary_tier INTEGER,
    job_title TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status_code TEXT,
    effort_hours INTEGER,
    progress_percentage INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT,
    access_level INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, INSERT ON project_tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN seniority_rating INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, office_location) VALUES ('Research', 'RES', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Development', 'DEV', 'Building B');
INSERT INTO employees (first_name, last_name, email, employment_date) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01');
INSERT INTO employees (first_name, last_name, email, employment_date) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-06-15');
INSERT INTO projects (project_name, priority_level) VALUES ('Alpha', 1);
INSERT INTO projects (project_name, priority_level) VALUES ('Beta', 2);
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (1, 'Design Database', 20);
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (1, 'Setup API', 40);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Dependencies installed');
INSERT INTO project_assignments (employee_id, project_id, access_level) VALUES (1, 1, 5);
INSERT INTO project_assignments (employee_id, project_id, access_level) VALUES (2, 2, 3);
UPDATE employees SET salary_tier = 5 WHERE first_name = 'Alice';
UPDATE projects SET estimated_cost = 50000.00 WHERE project_name = 'Alpha';
UPDATE project_tasks SET status_code = 'IN_PROGRESS' WHERE task_name = 'Design Database';
UPDATE departments SET budget_limit = 100000.00 WHERE code = 'DEV';
UPDATE employees SET job_title = 'Senior Developer' WHERE email = 'alice@company.com';
UPDATE projects SET is_completed = TRUE WHERE project_name = 'Alpha' AND end_date IS NOT NULL;
UPDATE task_comments SET comment_body = 'Urgent update' WHERE id = 1;
UPDATE project_tasks SET progress_percentage = 50 WHERE id = 1;
UPDATE departments SET head_count_limit = 50 WHERE name = 'Research';
UPDATE employees SET seniority_rating = 10 WHERE id = 1;
UPDATE projects SET sponsor_name = 'John Doe' WHERE id = 2;
UPDATE project_tasks SET priority_label = 'High' WHERE id = 1;
UPDATE task_comments SET edit_count = 1 WHERE id = 1;
UPDATE project_assignments SET is_primary_assignment = TRUE WHERE assignment_id = 1;