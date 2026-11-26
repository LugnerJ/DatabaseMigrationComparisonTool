DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(emp_id),
    description TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_member;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2023-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2023-02-20', 1);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Database Migration', 'Migrate systems to Postgres', '2024-01-01', 1);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Schema Design', '2024-02-01');
INSERT INTO project_tasks (milestone_id, title, priority, assigned_to) VALUES (1, 'Setup Tables', 1, 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Ensure all constraints are valid.');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN last_edited TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 100000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2023-05-10', 2);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Internal Portal', 'Staff management system', '2024-03-01', 2);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Frontend Development', '2024-04-01');
INSERT INTO project_tasks (milestone_id, title, priority, assigned_to) VALUES (2, 'Design CSS', 2, 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Adding mobile responsive styles.');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'Designer');
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2023-06-15', 3);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Q3 Outreach', 'Quarterly sales outreach', '2024-07-01', 3);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (3, 'Campaign Prep', '2024-07-15');
INSERT INTO project_tasks (milestone_id, title, priority, assigned_to) VALUES (3, 'Contact Leads', 3, 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Reached out to top 50 clients.');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (3, 3, 'Sales Lead');
INSERT INTO departments (name, location, budget) VALUES ('IT', 'Austin', 400000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id) VALUES ('Edward', 'Norton', 'ed@company.com', '2023-07-01', 4);
INSERT INTO projects (title, description, start_date, manager_id) VALUES ('Server Cleanup', 'Delete old data', '2024-08-01', 4);
INSERT INTO project_milestones (project_id, title, due_date) VALUES (4, 'Cleanup Phase 1', '2024-08-15');
INSERT INTO project_tasks (milestone_id, title, priority, assigned_to) VALUES (4, 'Backup Data', 1, 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Backups verified successfully.');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (4, 4, 'System Admin');