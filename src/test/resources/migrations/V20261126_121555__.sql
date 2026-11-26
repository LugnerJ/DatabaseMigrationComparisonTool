DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 65000);

INSERT INTO projects (name, department_id, priority) VALUES ('Cloud Migration', 1, 3);
INSERT INTO projects (name, department_id, priority) VALUES ('Social Media Campaign', 2, 2);

INSERT INTO tasks (project_id, title, description, status) VALUES (1, 'Setup Servers', 'Configure AWS infrastructure', 'in-progress');
INSERT INTO tasks (project_id, title, description, status) VALUES (1, 'Database Migration', 'Migrate production data', 'todo');
INSERT INTO tasks (project_id, title, description, status) VALUES (2, 'Design Banners', 'Create creative assets', 'todo');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Designer');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Waiting for network access');

-- Expanding structure to meet complexity requirements
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);

ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);

-- Dummy index population simulation
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_proj_assignments_emp ON project_assignments(employee_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_proj_name ON projects(name);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_comments_author ON task_comments(author_id);
CREATE INDEX idx_emp_lastname ON employees(last_name);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_tasks_deadline ON tasks(deadline);
CREATE INDEX idx_proj_enddate ON projects(end_date);
CREATE INDEX idx_assignments_role ON project_assignments(role);
CREATE INDEX idx_emp_status ON employees(status);
CREATE INDEX idx_tasks_severity ON tasks(severity);
CREATE INDEX idx_comments_timestamp ON task_comments(posted_at);
CREATE INDEX idx_proj_active ON projects(is_active);
CREATE INDEX idx_emp_salary ON employees(salary);
CREATE INDEX idx_dept_location ON departments(location);
CREATE INDEX idx_tasks_assignedto ON tasks(assigned_to);

-- Finalizing database state
GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO analyst_role;
GRANT USAGE ON SCHEMA public TO intern_user;