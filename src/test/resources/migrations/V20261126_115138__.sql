DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_status TEXT DEFAULT 'pending'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location_city TEXT,
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    emergency_contact_phone TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    allocated_budget NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_name, location_city, budget, established_date) VALUES ('Engineering', 'Berlin', 500000.00, '2020-01-01');
INSERT INTO departments (dept_name, location_city, budget, established_date) VALUES ('Human Resources', 'Berlin', 150000.00, '2021-06-15');
INSERT INTO departments (dept_name, location_city, budget, established_date) VALUES ('Marketing', 'London', 300000.00, '2019-03-10');

INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@org.com', 'active');
INSERT INTO users (username, email, account_status) VALUES ('emp_one', 'e1@org.com', 'active');
INSERT INTO users (username, email, account_status) VALUES ('emp_two', 'e2@org.com', 'active');

INSERT INTO employees (user_id, dept_id, first_name, last_name, salary_grade) VALUES (2, 1, 'John', 'Doe', 5);
INSERT INTO employees (user_id, dept_id, first_name, last_name, salary_grade) VALUES (3, 1, 'Jane', 'Smith', 4);

INSERT INTO projects (project_name, start_date, end_date, status, priority_level, allocated_budget) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 'active', 3, 100000.00);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level, allocated_budget) VALUES ('Internal Portal', '2023-05-01', '2024-05-01', 'planned', 2, 50000.00);

INSERT INTO tasks (project_id, task_title, description, assigned_to, due_date, estimated_hours, complexity_score) VALUES (1, 'Setup Kubernetes', 'Define clusters', 1, '2023-12-01 17:00:00+00', 40.0, 8);
INSERT INTO tasks (project_id, task_title, description, assigned_to, due_date, estimated_hours, complexity_score) VALUES (1, 'Database Migration', 'Migrate production data', 2, '2023-11-15 17:00:00+00', 120.0, 9);
INSERT INTO tasks (project_id, task_title, description, assigned_to, due_date, estimated_hours, complexity_score) VALUES (2, 'Design Mockups', 'Create UI flow', 1, '2023-09-01 17:00:00+00', 20.0, 3);

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Database Engineer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 1, 'Designer');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Kubernetes setup is blocked by infrastructure.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Starting data migration tests.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Mockups approved.');

UPDATE employees SET salary_grade = 6 WHERE emp_id = 1;
UPDATE projects SET status = 'in-progress' WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 45.0 WHERE task_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE departments SET budget = 550000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET priority_level = 5 WHERE project_name = 'Cloud Migration';
UPDATE employees SET emergency_contact_phone = '555-0101' WHERE emp_id = 1;
UPDATE employees SET emergency_contact_phone = '555-0102' WHERE emp_id = 2;
UPDATE users SET account_status = 'verified' WHERE user_id > 1;
UPDATE tasks SET complexity_score = 10 WHERE task_id = 2;
UPDATE projects SET end_date = '2024-02-01' WHERE project_name = 'Cloud Migration';
UPDATE departments SET location_city = 'Munich' WHERE dept_name = 'Engineering';
UPDATE project_assignments SET role_name = 'Senior Architect' WHERE emp_id = 1 AND project_id = 1;
UPDATE task_comments SET comment_text = 'Updated: Kubernetes setup is now unblocked.' WHERE comment_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'emp_two' AND user_id = 3;
UPDATE employees SET hire_date = '2020-02-01' WHERE emp_id = 1;
UPDATE projects SET allocated_budget = 120000.00 WHERE project_id = 1;
UPDATE tasks SET description = 'Perform thorough testing' WHERE task_id = 2;
UPDATE task_comments SET comment_text = 'Need more time for testing' WHERE comment_id = 2;
UPDATE departments SET budget = 160000.00 WHERE dept_name = 'Human Resources';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE tasks ADD COLUMN severity_level TEXT DEFAULT 'low';
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN contact_person INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5,2);