DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON project_members TO staff_user;
GRANT SELECT ON project_tasks TO staff_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 1, '2019-05-20');

INSERT INTO projects (project_name, start_date, deadline, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 'IN_PROGRESS', 1);

INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Setup VPC', 'Configure virtual private cloud network', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Database Migration', 'Migrate production data to RDS', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date) VALUES (1, 'Load Balancer Config', 'Setup elastic load balancer', 2, '2023-04-01');

ALTER TABLE employees ADD COLUMN rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Senior Developer');

UPDATE employees SET rank = 5 WHERE emp_id = 1;
UPDATE employees SET rank = 4 WHERE emp_id = 2;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Tokyo', 300000.00, 'SLS-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Berlin', 150000.00, 'MKT-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Finance', 'Paris', 400000.00, 'FIN-001');

INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, rank) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 75000.00, 3, '2021-06-01', 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id, hire_date, rank) VALUES ('Bob', 'Wilson', 'bob.w@corp.com', 68000.00, 4, '2022-02-10', 2);

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;

INSERT INTO projects (project_name, start_date, deadline, status, manager_id, progress_percentage) VALUES ('Market Research', '2023-06-01', '2023-12-01', 'PLANNED', 2, 0);

INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, estimated_hours) VALUES (2, 'Competitor Analysis', 'Analyze top 5 competitors', 1, '2023-07-01', 50);
INSERT INTO project_tasks (project_id, task_name, description, priority, due_date, estimated_hours) VALUES (2, 'Customer Survey', 'Send surveys to client list', 2, '2023-08-01', 30);

INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 4, 'Coordinator');