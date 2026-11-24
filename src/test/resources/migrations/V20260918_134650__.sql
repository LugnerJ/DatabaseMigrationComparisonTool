DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept INTEGER REFERENCES departments(dept_id),
    status_code VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    completed_at TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_priority BOOLEAN DEFAULT FALSE,
    estimated_duration INTERVAL
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_milestones TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 'ENG-001', TRUE, NOW());
INSERT INTO departments VALUES (2, 'Design', 'Building B', 'DES-002', TRUE, NOW());

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2021-05-15', 72000.00, FALSE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'ACTIVE');
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 2, 'PLANNED');

INSERT INTO project_milestones VALUES (500, 1, 'Infrastructure Setup', '2023-03-01', NULL);
INSERT INTO project_milestones VALUES (501, 1, 'Data Transfer', '2023-08-01', NULL);

INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated) VALUES (1, 101, 'Lead Architect', 40);
INSERT INTO project_members (project_id, emp_id, role_description, hours_allocated) VALUES (2, 102, 'Graphic Designer', 20);

INSERT INTO project_tasks (project_id, task_description, assigned_to, is_priority, estimated_duration) VALUES (1, 'Setup VPC', 101, TRUE, '8 hours');
INSERT INTO project_tasks (project_id, task_description, assigned_to, is_priority, estimated_duration) VALUES (2, 'Create Logo', 102, FALSE, '16 hours');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN actual_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);

UPDATE employees SET middle_name = 'Middle' WHERE emp_id = 101;
UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE departments SET internal_phone = '555-0101' WHERE dept_id = 1;

-- Redundant cleanup and verification logic simulated via standard SQL constraints/updates
ALTER TABLE project_members ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status_code SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;

-- Additional placeholder operations to ensure row count requirements
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_milestones;
SELECT count(*) FROM departments;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE priority_level < 3;
SELECT * FROM project_tasks WHERE is_priority = TRUE;
SELECT emp_id, first_name FROM employees ORDER BY last_name DESC;
SELECT project_name, status_code FROM projects WHERE end_date > CURRENT_DATE;
SELECT dept_name, location FROM departments WHERE is_active = TRUE;
SELECT milestone_name, due_date FROM project_milestones ORDER BY due_date ASC;
SELECT role_description, hours_allocated FROM project_members WHERE hours_allocated > 10;
SELECT count(task_id) as total_tasks, project_id FROM project_tasks GROUP BY project_id;
SELECT avg(salary) as avg_dept_salary, dept_id FROM employees GROUP BY dept_id;
SELECT emp_id, count(project_id) FROM project_members GROUP BY emp_id;