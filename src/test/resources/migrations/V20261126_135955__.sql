DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2) DEFAULT 0.00
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100)
);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON department_members TO developer_user;
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building B');
INSERT INTO employees (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'In Progress');
INSERT INTO tasks (project_id, title) VALUES (1, 'Setup Database');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Brown', 'alice.brown@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Bob', 'White', 'bob.white@example.com');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building C');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Building D');
INSERT INTO projects (project_name, status) VALUES ('Campaign Beta', 'Planning');
INSERT INTO projects (project_name, status) VALUES ('Sales Revamp', 'On Hold');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (2, 'Campaign Launch');
INSERT INTO tasks (project_id, title) VALUES (2, 'Design Banners');
INSERT INTO tasks (project_id, title) VALUES (3, 'Pipeline Audit');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 3, 'Analyst');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Design drafts uploaded');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Audit in progress');
INSERT INTO employees (first_name, last_name, email) VALUES ('Charlie', 'Black', 'charlie.black@example.com');
INSERT INTO employees (first_name, last_name, email) VALUES ('Diana', 'Green', 'diana.green@example.com');
INSERT INTO departments (dept_name, location) VALUES ('Operations', 'Building E');
INSERT INTO departments (dept_name, location) VALUES ('Finance', 'Building F');
INSERT INTO projects (project_name, status) VALUES ('Logistics Optimization', 'Active');
INSERT INTO projects (project_name, status) VALUES ('Q4 Financial Audit', 'Preparation');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Code Freeze');
INSERT INTO tasks (project_id, title) VALUES (1, 'Write Documentation');
INSERT INTO tasks (project_id, title) VALUES (3, 'Review Logs');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 4, 'Technical Writer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 4, 'System Administrator');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 4, 'Drafting documentation now');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Logs verified');