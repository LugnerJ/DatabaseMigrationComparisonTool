DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('Engineering', 'Building A', 2, 500000.00);
INSERT INTO projects (project_name, dept_id, start_date, status, priority, description) VALUES ('Database Migration', 1, '2023-10-01', 'In Progress', 1, 'Migration of legacy schemas to Postgres 16');
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, complexity_score, estimated_hours) VALUES (1, 1, 'Initial Schema Design', '2023-10-15', 5, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, complexity_score, estimated_hours) VALUES (1, 1, 'Performance Optimization', '2023-10-20', 8, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, complexity_score, estimated_hours) VALUES (1, 2, 'Migration Documentation', '2023-10-25', 3, 10);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 90000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 70000.00);
INSERT INTO departments (dept_name, location, manager_id, budget) VALUES ('HR', 'Building B', 3, 200000.00);
INSERT INTO projects (project_name, dept_id, start_date, status, priority, description) VALUES ('Staff Training', 2, '2023-11-01', 'Planning', 2, 'Annual workshop');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Supervisor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'HR Lead');
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, complexity_score, estimated_hours) VALUES (2, 3, 'Venue Booking', '2023-11-05', 2, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, complexity_score, estimated_hours) VALUES (2, 4, 'Speaker Invitation', '2023-11-10', 4, 15);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 10000.00 WHERE project_id = 2;
UPDATE project_tasks SET priority_level = 'High' WHERE complexity_score > 5;
UPDATE project_tasks SET priority_level = 'Medium' WHERE complexity_score <= 5 AND complexity_score > 2;
UPDATE project_tasks SET priority_level = 'Low' WHERE complexity_score <= 2;