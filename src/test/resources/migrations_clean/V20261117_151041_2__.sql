DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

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
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 98000, 'Team Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-06-10', 70000, 'HR Manager');

INSERT INTO projects (name, start_date, end_date, manager_id, status, priority, description) 
VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 2, 'In Progress', 1, 'Migrate all servers to AWS');
INSERT INTO projects (name, start_date, end_date, manager_id, status, priority, description) 
VALUES ('Internal Training', '2023-06-01', '2023-12-31', 3, 'Planned', 2, 'Q3 employee workshop');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Backend Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Project Manager');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, notes) 
VALUES (1, 'Database Schema Migration', 1, '2023-10-15', 8, 'Handle large datasets');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, notes) 
VALUES (1, 'Load Balancer Config', 2, '2023-11-01', 5, 'Configure Nginx clusters');

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE status = 'In Progress';
UPDATE project_tasks SET estimated_hours = 40 WHERE complexity_score > 5;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE name = 'Engineering';
UPDATE employees SET phone_number = '555-0101' WHERE last_name = 'Doe';
UPDATE projects SET client_name = 'Internal' WHERE name = 'Cloud Migration';
UPDATE project_tasks SET priority_level = 'High' WHERE complexity_score >= 8;
UPDATE departments SET manager_name = 'Alice Brown' WHERE name = 'HR';
UPDATE employees SET home_address = '123 Main St' WHERE last_name = 'Smith';
UPDATE projects SET version_number = 2 WHERE name = 'Cloud Migration';

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, notes, estimated_hours, priority_level) 
VALUES (2, 'Prepare slides', 3, '2023-07-01', 2, 'Use PowerPoint', 10, 'Low');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, complexity_score, notes, estimated_hours, priority_level) 
VALUES (2, 'Book venue', 3, '2023-07-15', 3, 'Auditorium A', 5, 'Medium');