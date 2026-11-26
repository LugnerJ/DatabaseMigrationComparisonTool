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
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'j.smith@company.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Brown', 'a.brown@company.com', 2, '2019-11-05', 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Wilson', 'b.wilson@company.com', 3, '2022-06-10', 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'c.davis@company.com', 4, '2021-08-30', 75000);

INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Database Migration', 'Migrate legacy data', '2023-01-01', 1, 'IN_PROGRESS');
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Cloud Infrastructure', 'Move to AWS', '2023-02-01', 2, 'PLANNED');
INSERT INTO projects (title, description, start_date, priority, status) VALUES ('Customer Portal', 'Build new web interface', '2023-03-01', 1, 'IN_PROGRESS');

INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 1, '2023-01-15', 20);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Export', 2, '2023-01-20', 40);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Networking Setup', 2, '2023-03-01', 30);
INSERT INTO tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'Frontend UI', 1, '2023-04-01', 80);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design drafted.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Reviewing the ERD.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Export scripts ready.');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);