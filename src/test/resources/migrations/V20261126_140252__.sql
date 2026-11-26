DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS application_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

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
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    allocated_percentage INTEGER
);

CREATE TABLE application_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    details TEXT,
    severity INTEGER,
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget, location, internal_code) VALUES ('Engineering', 500000, 'Building A', 'ENG-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Marketing', 250000, 'Building B', 'MKT-001');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000, 'Building C', 'SLS-001');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number) 
VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer', '555-0101');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number) 
VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 85000, 'Backend Dev', '555-0102');

INSERT INTO projects (title, start_date, end_date, manager_id, priority, status, budget_limit) 
VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 1, 'In Progress', 100000);

INSERT INTO tasks (project_id, assigned_to, description, due_date, completed, estimated_hours, severity_level) 
VALUES (1, 2, 'Setup Kubernetes clusters', '2023-12-31', FALSE, 40, 'High');

INSERT INTO task_comments (task_id, author_id, content, is_public) 
VALUES (1, 1, 'Ensure security groups are locked down.', TRUE);

INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_percentage) 
VALUES (1, 2, 'DevOps', 100);

INSERT INTO application_logs (event_type, details, severity) 
VALUES ('SYSTEM_INIT', 'Initial database schema migration completed successfully.', 1);

UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Engineer';
UPDATE projects SET status = 'Planning' WHERE priority > 5;
UPDATE tasks SET completed = TRUE WHERE description LIKE '%cluster%';
UPDATE task_comments SET content = 'Archived comment: ' || content WHERE created_at < '2023-01-01';
UPDATE application_logs SET severity = 2 WHERE event_type = 'LOGIN_ATTEMPT';

-- Additional dummy data to ensure length and complexity
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 60000, 'Analyst');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2019-11-02', 75000, 'Sales Rep');
INSERT INTO projects (title, start_date, end_date, manager_id, priority, status) VALUES ('Global Marketing', '2023-09-01', '2024-09-01', 1, 2, 'Planning');
INSERT INTO tasks (project_id, assigned_to, description, due_date, estimated_hours) VALUES (1, 1, 'Finalize budget', '2023-12-01', 10);
INSERT INTO application_logs (event_type, details, severity) VALUES ('MAINTENANCE', 'Routine patch performed', 1);
INSERT INTO application_logs (event_type, details, severity) VALUES ('DATA_SYNC', 'Syncing external CRM', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Needs review');
INSERT INTO project_assignments (project_id, employee_id, role_name, allocated_percentage) VALUES (1, 1, 'Manager', 50);

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12,2);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE task_comments ALTER COLUMN content TYPE VARCHAR(500);
ALTER TABLE application_logs ALTER COLUMN event_type TYPE VARCHAR(100);
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';