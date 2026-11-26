DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 2000000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2022-01-15');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 88000, '2022-02-20');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2023-05-10');

INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-12-31', 1000000, 'active');
INSERT INTO projects (title, description, start_date, end_date, budget_allocated, status) VALUES ('AI Research', 'Develop internal LLM', '2024-03-01', '2025-03-01', 500000, 'planned');

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, details) VALUES (1, 'Setup AWS VPC', 1, 1, '2024-02-01', 'Prepare network infrastructure');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, details) VALUES (1, 'Database Schema Migration', 2, 2, '2024-03-01', 'Export and import existing schemas');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 2;
UPDATE project_tasks SET completed = TRUE WHERE task_id = 1;

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12, 2);
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'proposed';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;

INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('David', 'Wilson', 'david@company.com', 2, 60000, '2023-08-01');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', 1, 92000, '2021-11-12');

UPDATE departments SET department_head_id = 1 WHERE name = 'Engineering';
UPDATE departments SET department_head_id = 3 WHERE name = 'Marketing';

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, details, estimated_hours) VALUES (2, 'Model Training', 1, 1, '2024-06-01', 'Train basic model on set A', 160);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, due_date, details, estimated_hours) VALUES (2, 'Data Cleaning', 2, 4, '2024-04-01', 'Preprocess raw input data', 80);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

UPDATE projects SET owner_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET owner_id = 1 WHERE title = 'AI Research';

INSERT INTO employees (first_name, last_name, email, dept_id, salary, hire_date) VALUES ('Frank', 'Miller', 'frank@company.com', 2, 55000, '2024-01-10');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET category = 'Development' WHERE project_id = 2;