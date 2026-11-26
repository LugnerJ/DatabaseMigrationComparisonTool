DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, '2021-03-22', 92000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, '2019-11-05', 70000, 'Manager');

INSERT INTO projects (project_name, start_date, end_date, status, priority_level) 
VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority_level) 
VALUES ('UI Redesign', '2023-06-01', '2023-09-01', 'Planned', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Setup AWS', 'Configuring VPC and EC2 instances', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Database Migration', 'Moving data to RDS', 2, '2023-03-01', 80);

INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 1, 'VPC setup completed successfully.');
INSERT INTO task_comments (task_id, author_id, comment_text) 
VALUES (1, 2, 'Starting EC2 instances next.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) 
VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) 
VALUES (1, 2, 'Backend Developer', '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

CREATE INDEX idx_employee_department ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_department_location ON departments(location);
CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_projects_priority ON projects(priority_level);
CREATE INDEX idx_employees_job_title ON employees(job_title);
CREATE INDEX idx_departments_name ON departments(name);

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;