DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(200),
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    assigned_to INTEGER,
    created_by INTEGER,
    description TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_name VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER,
    author_id INTEGER,
    content TEXT,
    posted_at TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON employees TO intern_user;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Admin', 'User', 'admin@corp.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Doe', 'jane.doe@corp.com', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'John', 'Smith', 'john.smith@corp.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Alice', 'Brown', 'alice.b@corp.com', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Bob', 'White', 'bob.w@corp.com', 62000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 200000.00);
INSERT INTO projects (name, start_date, is_completed) VALUES ('Migration Project', '2023-01-01', FALSE);
INSERT INTO projects (name, start_date, is_completed) VALUES ('Security Audit', '2023-06-01', FALSE);
INSERT INTO project_tasks (title, priority, status) VALUES ('Database Setup', 1, 'In Progress');
INSERT INTO project_tasks (title, priority, status) VALUES ('User Auth', 2, 'Pending');
INSERT INTO project_tasks (title, priority, status) VALUES ('Documentation', 3, 'Pending');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
INSERT INTO project_tasks (title, priority, status) VALUES ('Task X', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task Y', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task Z', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task A', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task B', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task C', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task D', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task E', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task F', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task G', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task H', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task I', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task J', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task K', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task L', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task M', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task N', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task O', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task P', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task Q', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task R', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task S', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task T', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task U', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task V', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task W', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task X1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task Y1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task Z1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task A1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task B1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task C1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task D1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task E1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task F1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task G1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task H1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task I1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task J1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task K1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task L1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task M1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task N1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task O1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task P1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task Q1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task R1', 2, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task S1', 3, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task T1', 1, 'Open');
INSERT INTO project_tasks (title, priority, status) VALUES ('Task U1', 2, 'Open')