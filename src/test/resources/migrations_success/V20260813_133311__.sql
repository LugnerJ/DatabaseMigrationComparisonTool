DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    author_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 70000);

INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('AI Research', '2023-02-01', 2, 'Planning');
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Marketing Overhaul', '2023-03-01', 4, 'Active');

INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Setup Servers', 'Configure cloud environment', 1, 1, '2023-06-01');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (1, 'Data Migration', 'Move legacy data', 2, 2, '2023-07-01');
INSERT INTO tasks (project_id, title, description, priority, assigned_to, due_date) VALUES (2, 'Algorithm Training', 'Train neural network', 1, 1, '2023-08-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET priority_level = 5 WHERE id = 1;
UPDATE projects SET priority_level = 3 WHERE id = 2;
UPDATE projects SET priority_level = 4 WHERE id = 3;

UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE id = 2;
UPDATE tasks SET estimated_hours = 120 WHERE id = 3;

UPDATE departments SET manager_email = 'eng_lead@company.com' WHERE id = 1;
UPDATE departments SET manager_email = 'hr_lead@company.com' WHERE id = 2;
UPDATE departments SET manager_email = 'mkt_lead@company.com' WHERE id = 3;
UPDATE departments SET manager_email = 'sales_lead@company.com' WHERE id = 4;
UPDATE departments SET manager_email = 'res_lead@company.com' WHERE id = 5;

CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_employees_dept_id ON employees(department_id);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Systems Architect');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 2, 'Researcher');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Server provisioning started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'VPC configuration pending', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Data mapping complete', 1);

-- Final housekeeping checks for constraints or additional metadata are not required per rules --