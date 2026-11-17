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
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT,
    deadline DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, 1);

INSERT INTO projects (title, status, start_date, end_date, department_id) VALUES ('Cloud Migration', 'In Progress', '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (title, status, start_date, end_date, department_id) VALUES ('Rebranding', 'Planning', '2023-09-01', '2024-01-01', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, priority, completed) VALUES (1, 1, 'Architecture Review', '2023-12-01', 1, FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, priority, completed) VALUES (1, 2, 'Database Schema Update', '2023-12-15', 2, FALSE);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percent INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN description TEXT;

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_projects_dept ON projects(department_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET progress_percent = 25 WHERE status = 'In Progress';
UPDATE project_tasks SET description = 'High priority task' WHERE priority = 1;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, active) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-07-01', 65000, 2, TRUE);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, active) VALUES ('Dana', 'White', 'dana@company.com', '2023-01-10', 95000, 1, TRUE);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Database Admin');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Specialist');

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, priority, completed, description) VALUES (2, 3, 'Market Research', '2023-11-20', 3, FALSE, 'Comprehensive study');

COMMIT;