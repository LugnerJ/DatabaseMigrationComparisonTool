DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    location VARCHAR(200)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250),
    description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    status VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;
GRANT INSERT ON task_comments TO junior_dev;
INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Alice', 'Smith', 'alice@company.com', 5);
INSERT INTO employees (first_name, last_name, email, salary_grade) VALUES ('Bob', 'Jones', 'bob@company.com', 3);
INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('SEO Optimization', '2023-02-15', 2, 'Planning');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Setup Kubernetes', 1, '2023-06-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Database Sharding', 2, '2023-07-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (2, 'Keyword Research', 1, '2023-04-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (2, 'Content Audit', 3, '2023-05-01');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup is done');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Waiting for credentials');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Reviewing sharding logic');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Starting research');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 2, 'Need more time');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, status) VALUES (1, 2, 40, 'Active');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, status) VALUES (2, 1, 80, 'Pending');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, status) VALUES (3, 2, 20, 'Completed');
INSERT INTO project_assignments (task_id, employee_id, hours_allocated, status) VALUES (4, 2, 30, 'Active');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN status SET DEFAULT 'Assigned';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME COLUMN employee_id TO staff_id;
ALTER TABLE staff_members RENAME COLUMN first_name TO given_name;
ALTER TABLE staff_members RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME TO client_projects;
ALTER TABLE client_projects RENAME COLUMN project_id TO id;
ALTER TABLE client_projects RENAME COLUMN project_name TO label;
ALTER TABLE departments RENAME TO organizational_units;
ALTER TABLE organizational_units RENAME COLUMN dept_id TO unit_id;
ALTER TABLE organizational_units RENAME COLUMN dept_name TO name;
ALTER TABLE project_tasks RENAME TO work_tasks;
ALTER TABLE work_tasks RENAME COLUMN task_id TO id;
ALTER TABLE work_tasks RENAME COLUMN title TO heading;
ALTER TABLE task_comments RENAME TO feedback;
ALTER TABLE feedback RENAME COLUMN comment_id TO id;
ALTER TABLE feedback RENAME COLUMN comment_text TO content;
ALTER TABLE project_assignments RENAME TO labor_allocation;
ALTER TABLE labor_allocation RENAME COLUMN assignment_id TO id;
ALTER TABLE labor_allocation RENAME COLUMN hours_allocated TO total_hours;
ALTER TABLE project_members RENAME TO squad_members;
ALTER TABLE squad_members RENAME COLUMN member_id TO id;