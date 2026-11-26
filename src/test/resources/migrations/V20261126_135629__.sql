DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Marketing', 'San Francisco', 2000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('HR', 'Chicago', 1000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Sales', 'Austin', 3000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Finance', 'Boston', 2500000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 88000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Brown', 'bob.b@example.com', 72000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 82000, 4);

INSERT INTO projects (project_name, status, department_id) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, department_id) VALUES ('Q4 Campaign', 'Planned', 2);
INSERT INTO projects (project_name, status, department_id) VALUES ('Employee Portal', 'Completed', 3);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Refactor Database Schema', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup CI/CD Pipeline', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Define Audience Segments', 3, 3);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Review Benefits Module', 4, 4);

INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Pending review on sub-tasks.');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Pipeline is stable.');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);

UPDATE projects SET project_manager_id = 1 WHERE project_id = 1;
UPDATE projects SET project_manager_id = 3 WHERE project_id = 2;
UPDATE projects SET project_manager_id = 4 WHERE project_id = 3;

UPDATE departments SET department_head_id = 1 WHERE department_id = 1;
UPDATE departments SET department_head_id = 3 WHERE department_id = 2;
UPDATE departments SET department_head_id = 4 WHERE department_id = 3;

UPDATE project_tasks SET status = 'Pending' WHERE status IS NULL;
UPDATE employees SET office_code = 'HQ-01';
UPDATE projects SET priority_level = 5;
UPDATE departments SET tax_id = 'TAX-12345';
UPDATE project_assignments SET cost_center = 'CC-88';