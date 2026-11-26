DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON task_comments TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 'Tech Lead');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Brown', 'abrown@example.com', 2, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Wilson', 'bwilson@example.com', 3, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Davis', 'cdavis@example.com', 5, 'Operations Director');

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Alpha Phase', 50000.00, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Beta Launch', 75000.00, '2023-06-01', 2);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Omega Initiative', 120000.00, '2023-11-01', 5);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup environment', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Database Schema', 2, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Frontend Wireframes', 1, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Logistics Analysis', 3, 60);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Reviewer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 4, 'Coordinator');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Environment ready');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Schema pending review');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 4, 'Wireframes are complete');

ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20) DEFAULT 'GEN';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);