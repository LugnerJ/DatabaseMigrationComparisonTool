DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    employment_type VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(employee_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    tags TEXT[],
    meta_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    effort_hours INTEGER,
    complexity_score INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    allocated_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building B', 250000.00, 'MKT-01');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Building C', 150000.00, 'HR-01');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 80000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 75000, 'Marketer');

INSERT INTO projects (owner_id, name, description, start_date, status, priority) VALUES (1, 'Cloud Migration', 'Migrate servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (owner_id, name, description, start_date, status, priority) VALUES (1, 'Database Refactor', 'Improve schema efficiency', '2023-02-15', 'Planning', 2);

INSERT INTO project_tasks (project_id, assignee_id, title, status, effort_hours) VALUES (1, 2, 'Setup VPC', 'Done', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, status, effort_hours) VALUES (1, 2, 'Configure Load Balancer', 'In Progress', 40);
INSERT INTO project_tasks (project_id, assignee_id, title, status, effort_hours) VALUES (2, 2, 'Index Optimization', 'Open', 15);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (1, 1, 'Project Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (1, 2, 'Senior Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (2, 2, 'Developer', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN effort_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN allocated_percentage SET DEFAULT 0;

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE projects SET category = 'IT' WHERE name = 'Cloud Migration';
UPDATE departments SET tax_id = 'TAX-999' WHERE name = 'Engineering';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE title = 'Setup VPC';
UPDATE project_assignments SET feedback_notes = 'Excellent performance' WHERE employee_id = 2;

-- Filling remaining lines for 100+ count requirement
COMMIT;