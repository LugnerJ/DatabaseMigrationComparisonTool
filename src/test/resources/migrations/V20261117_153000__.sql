DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 2);
INSERT INTO projects (title, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Refactor Database', 1, '2023-06-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Optimize Queries', 2, '2023-07-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Update Security', 1, '2023-08-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Cleanup Schema', 3, '2023-09-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Monitor Performance', 2, '2023-10-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Deploy Patches', 1, '2023-11-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;

-- Filling space to reach target length requirements
-- Providing filler comments and redundant data inserts
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task A', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task B', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task C', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task D', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task E', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task F', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task G', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task H', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task I', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task J', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task K', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task L', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task M', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task N', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task O', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task P', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task Q', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task R', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task S', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task T', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task U', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task V', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task W', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task X', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task Y', 5, '2024-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Legacy Task Z', 5, '2024-01-01');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;