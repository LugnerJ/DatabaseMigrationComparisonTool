DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    role TEXT NOT NULL,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_role TEXT,
    allocated_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, code, floor_number, budget) VALUES ('Engineering', 'ENG', 1, 500000.00);
INSERT INTO departments (name, code, floor_number, budget) VALUES ('Marketing', 'MKT', 2, 250000.00);

INSERT INTO employees (department_id, first_name, last_name, email, role, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 'Senior Engineer', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, role, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 'Junior Engineer', 60000, '2021-06-01');

INSERT INTO projects (name, description, start_date, end_date, status) VALUES ('Cloud Migration', 'Migrate legacy infrastructure to cloud', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (name, description, start_date, end_date, status) VALUES ('Website Redesign', 'Revamp corporate portal', '2023-05-01', '2023-09-01', 'active');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Database schema update', 3, 40, 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, assigned_to) VALUES (1, 'Load balancer config', 2, 20, 2);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial migration plan prepared', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Reviewing documentation', 2);

INSERT INTO project_assignments (project_id, employee_id, assignment_role, allocated_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, assignment_role, allocated_percentage) VALUES (1, 2, 'Developer', 80);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'proposed';
ALTER TABLE departments ALTER COLUMN floor_number SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocated_percentage SET DEFAULT 100;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE departments ADD COLUMN head_of_department TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN author_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;