DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 2000000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000, 1);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Cloud Migration', 'Active', 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor Auth', 1, 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Started working on the authentication module');
INSERT INTO task_history (task_id, change_description) VALUES (1, 'Task created by system');
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Berlin', 500000.00);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Brown', 'alice@example.com', 70000, 3);
INSERT INTO projects (project_name, status, manager_id) VALUES ('Office Expansion', 'Planned', 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Draft Floor Plan', 2, 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Initial draft completed');
INSERT INTO task_history (task_id, change_description) VALUES (2, 'Initial planning phase');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 1, 'Manager');
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Cleanup DB', 3, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Optimize Index', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Final Deployment', 1, 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Cleanup task initiated');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 2, 'Performance analysis running');
INSERT INTO task_history (task_id, change_description) VALUES (3, 'Status updated to In Progress');
INSERT INTO task_history (task_id, change_description) VALUES (4, 'Status updated to In Progress');
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Wilson', 'bob@example.com', 65000, 2);
INSERT INTO projects (project_name, status) VALUES ('Marketing Campaign', 'Active');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Design Logo', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 1, 'Discussing brand colors');
INSERT INTO task_history (task_id, change_description) VALUES (5, 'Brainstorming session');
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie@example.com', 75000, 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Ad Placement', 1);
INSERT INTO task_history (task_id, change_description) VALUES (6, 'Media buying finalized');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Content Creation', 2);
INSERT INTO task_history (task_id, change_description) VALUES (7, 'Initial copy ready for review');
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Diana', 'Evans', 'diana@example.com', 80000, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Security Review', 1, 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 5, 'Security audit starting now');
INSERT INTO task_history (task_id, change_description) VALUES (8, 'Automated scans completed');