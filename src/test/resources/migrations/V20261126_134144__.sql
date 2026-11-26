DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    headquarters_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON projects TO staff_user;

INSERT INTO departments (name, code, headquarters_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, headquarters_location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO departments (name, code, headquarters_location, budget) VALUES ('Human Resources', 'HR', 'Building C', 100000.00);
INSERT INTO departments (name, code, headquarters_location, budget) VALUES ('Operations', 'OPS', 'Building D', 300000.00);
INSERT INTO departments (name, code, headquarters_location, budget) VALUES ('Finance', 'FIN', 'Building E', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 2, 72000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'rbrown@corp.com', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Emily', 'Davis', 'edavis@corp.com', 3, 65000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Michael', 'Wilson', 'mwilson@corp.com', 4, 78000.00);

INSERT INTO projects (title, description, status, department_id) VALUES ('Alpha', 'Core infrastructure migration', 'In Progress', 1);
INSERT INTO projects (title, description, status, department_id) VALUES ('Beta', 'Market research expansion', 'Planning', 2);
INSERT INTO projects (title, description, status, department_id) VALUES ('Gamma', 'Hiring automation', 'Completed', 3);
INSERT INTO projects (title, description, status, department_id) VALUES ('Delta', 'Warehouse optimization', 'In Progress', 4);
INSERT INTO projects (title, description, status, department_id) VALUES ('Epsilon', 'Annual budget auditing', 'Planning', 5);

INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Setup CI/CD', 1, 1, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (1, 'Database Refactor', 3, 1, 80);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (2, 'Campaign Strategy', 2, 2, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (4, 'Inventory Audit', 5, 2, 60);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, estimated_hours) VALUES (3, 'Review Policy', 4, 3, 15);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Schema design in progress', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Awaiting approval', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Hardware issues reported', 5);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Feedback received', 4);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Engineer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 3, 'Backend Developer', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 2, 'Marketing Analyst', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (4, 5, 'Operations Manager', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (3, 4, 'HR Coordinator', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);