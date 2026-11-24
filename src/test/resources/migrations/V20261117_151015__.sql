DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INTEGER REFERENCES employee_details(id),
    title VARCHAR(500),
    deadline DATE,
    priority SMALLINT DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    duration_hours INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employee_details(id)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_details TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start DATE;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Engineering', 'Building A', 5000000.00, 'ENG-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Human Resources', 'Building B', 1200000.00, 'HR-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('Sales', 'Building C', 3500000.00, 'SAL-001');

INSERT INTO employee_details (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000, '2020-01-15');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 88000, '2021-03-22');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000, '2019-11-01');

INSERT INTO projects (manager_id, title, deadline, priority, progress_percentage) VALUES (1, 'Migration V2', '2025-12-31', 5, 10);
INSERT INTO projects (manager_id, title, deadline, priority, progress_percentage) VALUES (2, 'Cloud Transition', '2026-06-30', 4, 5);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 3, 'HR Consultant');

INSERT INTO project_tasks (project_id, task_name, duration_hours, status, assigned_to) VALUES (1, 'Schema Design', 40, 'COMPLETED', 1);
INSERT INTO project_tasks (project_id, task_name, duration_hours, status, assigned_to) VALUES (1, 'Data Migration', 80, 'IN_PROGRESS', 2);
INSERT INTO project_tasks (project_id, task_name, duration_hours, status, assigned_to) VALUES (2, 'Policy Update', 20, 'PENDING', 3);

UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE employee_details SET salary = salary + 5000 WHERE department_id = 1;
UPDATE project_tasks SET status = 'COMPLETED' WHERE duration_hours < 30;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Marketing', 'Building D', 2000000.00, 'MAR-001');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Dana', 'White', 'dana@example.com', 82000, '2022-05-10');
INSERT INTO projects (manager_id, title, deadline, priority, progress_percentage) VALUES (4, 'Brand Revamp', '2025-09-01', 3, 0);
INSERT INTO project_tasks (project_id, task_name, duration_hours, status, assigned_to) VALUES (3, 'Logo Redesign', 60, 'PENDING', 4);

ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Campus';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employee_details ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'PENDING';

UPDATE projects SET priority = 1 WHERE title LIKE 'Migration%';
UPDATE employee_details SET is_active = FALSE WHERE salary < 70000;
UPDATE project_tasks SET duration_hours = duration_hours + 10 WHERE status = 'PENDING';

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Operations', 'Building E', 4000000.00, 'OPS-001');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Eve', 'Davis', 'eve@example.com', 92000, '2021-08-12');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 4, 'Creative Director');

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN capacity INTEGER DEFAULT 50;

UPDATE employee_details SET remote_work = TRUE WHERE department_id = 1;
UPDATE projects SET is_confidential = TRUE WHERE title = 'Cloud Transition';
UPDATE departments SET capacity = 100 WHERE name = 'Engineering';

DELETE FROM project_tasks WHERE status = 'ABANDONED';
DELETE FROM project_members WHERE role_description = 'Placeholder';
DELETE FROM employee_details WHERE email IS NULL;

INSERT INTO departments (name, location, budget, internal_code) VALUES ('Legal', 'Building F', 1500000.00, 'LEG-001');
INSERT INTO employee_details (department_id, first_name, last_name, email, salary, hire_date) VALUES (5, 'Frank', 'Castle', 'frank@example.com', 110000, '2020-02-20');

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN priority_level SMALLINT DEFAULT 1;

UPDATE projects SET budget_estimate = 50000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE id = 2;
UPDATE project_tasks SET priority_level = 2 WHERE duration_hours > 50;

COMMIT;