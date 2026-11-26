DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000, '2019-11-05');

INSERT INTO projects (title, description, deadline, priority, manager_id) VALUES ('Database Migration', 'Migrate legacy data', '2024-12-31', 1, 1);
INSERT INTO projects (title, description, deadline, priority, manager_id) VALUES ('Website Refresh', 'Modernize frontend', '2024-06-30', 2, 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_tasks (project_id, title, status, estimated_hours, actual_hours) VALUES (1, 'Schema Design', 'Done', 20, 18);
INSERT INTO project_tasks (project_id, title, status, estimated_hours, actual_hours) VALUES (1, 'Data Mapping', 'In Progress', 40, 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours, actual_hours) VALUES (2, 'UX Research', 'Planned', 30, 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Eve', 'Williams', 'eve@company.com', 3, 65000, '2022-05-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Frank', 'Miller', 'frank@company.com', 2, 72000, '2023-02-12');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Grace', 'Wilson', 'grace@company.com', 1, 98000, '2021-09-01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Henry', 'Moore', 'henry@company.com', 3, 60000, '2023-11-15');

INSERT INTO project_tasks (project_id, title, status, estimated_hours, actual_hours) VALUES (2, 'Design System', 'Pending', 50, 0);
INSERT INTO project_tasks (project_id, title, status, estimated_hours, actual_hours) VALUES (2, 'API Integration', 'Planned', 60, 0);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;
UPDATE employees SET phone_number = '555-0106' WHERE id = 6;
UPDATE employees SET phone_number = '555-0107' WHERE id = 7;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'SAL01' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'Human Resources';

UPDATE projects SET progress_percentage = 45 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 6, 'Developer');

COMMIT;