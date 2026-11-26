DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_status VARCHAR(20);

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Sales', 'Building B', 102);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('HR', 'Building C', 103);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Marketing', 'Building A', 104);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Finance', 'Building D', 105);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Brown', 'bob.b@example.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 4, 85000);

INSERT INTO projects (project_name, status, priority) VALUES ('Alpha System', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Beta Migration', 'Planning', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Gamma Web', 'Completed', 3);
INSERT INTO projects (project_name, status, priority) VALUES ('Delta Security', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Epsilon Cloud', 'On Hold', 4);

INSERT INTO project_tasks (project_id, task_title, is_completed) VALUES (1, 'Design Database Schema', FALSE);
INSERT INTO project_tasks (project_id, task_title, is_completed) VALUES (1, 'Implement API', FALSE);
INSERT INTO project_tasks (project_id, task_title, is_completed) VALUES (2, 'Define Scope', TRUE);
INSERT INTO project_tasks (project_id, task_title, is_completed) VALUES (3, 'UI Design', TRUE);
INSERT INTO project_tasks (project_id, task_title, is_completed) VALUES (4, 'Security Audit', FALSE);

INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 2, 40);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (2, 3, 20);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (3, 5, 30);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (4, 1, 15);