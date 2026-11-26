DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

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
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by VARCHAR(100)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Berlin');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-10', 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-05-15', 85000, 'Backend Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2022-02-20', 70000, 'Marketing Specialist');

INSERT INTO projects (title, start_date, end_date, status, priority, manager_id, budget_allocated, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1, 100000, 'Moving infrastructure to the cloud');
INSERT INTO projects (title, start_date, end_date, status, priority, manager_id, budget_allocated, description) VALUES ('Website Redesign', '2023-06-01', '2023-09-01', 'Planned', 2, 2, 50000, 'Modernizing UI/UX');

INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours, actual_hours, created_by) VALUES (1, 'Define Architecture', 1, '2023-02-01', 'Completed', 40, 38, 'admin');
INSERT INTO tasks (project_id, title, assigned_to, due_date, status, estimated_hours, actual_hours, created_by) VALUES (1, 'Provision Servers', 2, '2023-03-01', 'In Progress', 80, 20, 'admin');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Architecture approved by stakeholders.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for cloud provider credentials.', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DevOps Engineer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100)