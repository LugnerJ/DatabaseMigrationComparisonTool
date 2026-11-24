DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO project_manager;
GRANT developer_role TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 88000);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Alpha System', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup DB', 'Initialize PostgreSQL instance', 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Paris', 100000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, 75000);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Beta Platform', '2023-06-01', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (2, 'Design API', 'Define endpoints', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (1, 'Refactor', 'Clean code', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Task started', 2);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'MVP Launch', '2024-01-01');
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12,2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 5;
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Berlin', 300000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', 4, 70000);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Gamma UI', '2023-12-01', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (3, 'Wireframes', 'Create mockups', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'API design pending', 1);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Designer');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Design Phase', '2023-09-01');
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Tokyo', 400000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 5, 90000);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Delta Audit', '2024-02-01', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (3, 'Usability', 'Test flows', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'In progress', 2);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 1, 'QA');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (3, 'Beta Release', '2024-05-01');
INSERT INTO departments (dept_name, location, budget) VALUES ('Support', 'Delhi', 150000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Diana', 'Black', 'diana.black@corp.com', 6, 60000);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Epsilon Fix', '2024-03-01', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (4, 'Patch bugs', 'Fix issues', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Fixing login', 2);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 2, 'Developer');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (4, 'Hotfix', '2024-03-15');