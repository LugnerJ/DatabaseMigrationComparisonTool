DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(is_completed) ON tasks TO employee_user;
GRANT SELECT, INSERT ON task_comments TO employee_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_phone_ext VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN operational_cost DECIMAL(15, 2);

INSERT INTO departments (name, location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('John', 'Doe', 'j.doe@company.com', '2020-01-15');
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Jane', 'Smith', 'j.smith@company.com', '2021-03-22');
INSERT INTO projects (title, description, budget, status) VALUES ('Cloud Migration', 'Migrate on-prem servers', 100000.00, 'In Progress');
INSERT INTO tasks (project_id, title, priority, due_date) VALUES (1, 'Setup VPC', 1, '2024-12-31 23:59:59');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');

UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE tasks SET actual_hours = 10 WHERE task_id = 1;
UPDATE employees SET salary_grade = 5 WHERE employee_id = 1;
UPDATE departments SET operational_cost = 5000.00 WHERE department_id = 1;
UPDATE projects SET complexity_score = 8 WHERE project_id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text, visibility_level) VALUES (1, 2, 'Pending review', 'Internal');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Schema Refactor', 2, 40);
INSERT INTO departments (name, location) VALUES ('HR', 'Building C');
INSERT INTO employees (first_name, last_name, email) VALUES ('Alice', 'Brown', 'a.brown@company.com');