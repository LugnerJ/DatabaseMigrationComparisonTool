DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Building E', 750000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 75000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2019-11-01', 65000, 'Designer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', 5, '2022-06-10', 95000, 'Researcher');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Miller', 'eve@company.com', 2, '2018-05-20', 60000, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1, 'Moving legacy systems to cloud');
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, description) VALUES ('Website Redesign', '2023-02-01', '2023-08-01', 'Planned', 2, 3, 'Modernizing UI');
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, description) VALUES ('Internal Portal', '2023-04-01', '2023-10-01', 'Active', 3, 2, 'New company intranet');
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, description) VALUES ('AI Research', '2023-05-01', '2024-05-01', 'Research', 1, 4, 'Exploring LLMs');
INSERT INTO projects (project_name, start_date, end_date, status, priority, manager_id, description) VALUES ('Q3 Hiring', '2023-07-01', '2023-09-30', 'Active', 2, 5, 'Recruiting new staff');

INSERT INTO tasks (project_id, assigned_to, title, due_date, completed, estimated_hours, actual_hours, complexity_level) VALUES (1, 2, 'Setup VPC', '2023-02-01', TRUE, 40, 35, 3);
INSERT INTO tasks (project_id, assigned_to, title, due_date, completed, estimated_hours, actual_hours, complexity_level) VALUES (1, 1, 'Configure Load Balancer', '2023-03-01', FALSE, 20, 10, 4);
INSERT INTO tasks (project_id, assigned_to, title, due_date, completed, estimated_hours, actual_hours, complexity_level) VALUES (2, 3, 'Create Wireframes', '2023-03-01', TRUE, 80, 85, 2);
INSERT INTO tasks (project_id, assigned_to, title, due_date, completed, estimated_hours, actual_hours, complexity_level) VALUES (3, 2, 'Build Auth Module', '2023-05-01', FALSE, 60, 20, 5);
INSERT INTO tasks (project_id, assigned_to, title, due_date, completed, estimated_hours, actual_hours, complexity_level) VALUES (4, 4, 'Gather Datasets', '2023-06-01', FALSE, 120, 40, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_person_id INTEGER;