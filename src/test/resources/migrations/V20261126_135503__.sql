DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    description TEXT,
    owner_id INTEGER REFERENCES employees(employee_id),
    budget_allocated NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level VARCHAR(20),
    notes TEXT
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
INSERT INTO departments (department_id, department_name, office_location, budget, manager_name) VALUES (1, 'Engineering', 'Building A', 500000.00, 'Jane Doe');
INSERT INTO departments (department_id, department_name, office_location, budget, manager_name) VALUES (2, 'HR', 'Building B', 200000.00, 'John Smith');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (101, 'Alice', 'Admin', 'alice@example.com', 95000, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (102, 'Bob', 'Dev', 'bob@example.com', 75000, 1, 'Junior Developer');
INSERT INTO projects (project_id, project_name, status, priority, owner_id) VALUES (50, 'Project Alpha', 'In Progress', 1, 101);
INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours, complexity_level) VALUES (1001, 50, 'Database Schema Design', 101, 20, 'High');
INSERT INTO tasks (task_id, project_id, title, assigned_to, estimated_hours, complexity_level) VALUES (1002, 50, 'API Integration', 102, 40, 'Medium');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text, visibility_level) VALUES (9001, 1001, 101, 'Need to optimize indexes', 'Private');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text, visibility_level) VALUES (9002, 1002, 102, 'API endpoints defined', 'Public');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project) VALUES (500, 50, 101, 'Lead');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project) VALUES (501, 50, 102, 'Contributor');