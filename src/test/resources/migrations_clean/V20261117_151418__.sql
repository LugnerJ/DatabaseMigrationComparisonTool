DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, role_name) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 'Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, role_name) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 'Manager');
INSERT INTO projects (title, description, start_date, priority_level, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', '2023-01-01', 1, 'In Progress');
INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-12-31 23:59:59', 'Pending', 40);
INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours) VALUES (1, 'Database Refactor', 2, '2023-11-30 23:59:59', 'Completed', 80);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting VPC configuration.');
INSERT INTO project_assignments (project_id, employee_id, assigned_role) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, employee_id, assigned_role) VALUES (1, 2, 'Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;

INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, role_name) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, 'HR Specialist');
INSERT INTO projects (title, description, start_date, priority_level, status) VALUES ('Internal Training', 'Employee development program', '2023-06-01', 2, 'Planning');
INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours) VALUES (2, 'Draft Syllabus', 3, '2023-10-15 17:00:00', 'In Progress', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Syllabus draft almost complete.');

ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'Main Campus';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_project_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_user;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;