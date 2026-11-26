DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    manager_id INTEGER,
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_name TEXT,
    assigned_to INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_employee FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO manager_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('John', 'Doe', 1, 'john.doe@corp.com', 85000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Jane', 'Smith', 1, 'jane.smith@corp.com', 92000);
INSERT INTO projects (title, manager_id, priority, status) VALUES ('Cloud Migration', 2, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup AWS environment', 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database optimization', 2, 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (name, budget, location_code) VALUES ('HR', 150000.00, 103);
INSERT INTO departments (name, budget, location_code) VALUES ('Sales', 300000.00, 104);
INSERT INTO departments (name, budget, location_code) VALUES ('Operations', 400000.00, 105);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Alice', 'Brown', 3, 'alice@corp.com', 60000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Bob', 'White', 4, 'bob@corp.com', 75000);
INSERT INTO employees (first_name, last_name, department_id, email, salary) VALUES ('Charlie', 'Davis', 5, 'charlie@corp.com', 80000);
INSERT INTO projects (title, manager_id, priority, status) VALUES ('Global Marketing', 3, 2, 'Planning');
INSERT INTO projects (title, manager_id, priority, status) VALUES ('Sales Automation', 4, 1, 'Active');
INSERT INTO projects (title, manager_id, priority, status) VALUES ('Warehouse Refactor', 5, 3, 'On Hold');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Ad Campaign', 3, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'CRM Integration', 4, 200);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Layout Planning', 5, 50);

ALTER TABLE projects ADD COLUMN quarterly_budget_review BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);

UPDATE employees SET employment_type = 'Full-time' WHERE id > 0;
UPDATE projects SET risk_level = 'Low' WHERE priority = 1;
UPDATE projects SET risk_level = 'Medium' WHERE priority = 2;
UPDATE projects SET risk_level = 'High' WHERE priority = 3;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE ON SCHEMA public TO analyst_user;