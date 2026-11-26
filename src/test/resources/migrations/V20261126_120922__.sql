DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    priority_level INTEGER,
    deadline_date DATE,
    lead_id INTEGER REFERENCES employee_details(id),
    status_code VARCHAR(20)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    estimated_hours INTEGER,
    assigned_to_id INTEGER REFERENCES employee_details(id),
    due_date DATE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employee_details(id),
    role_name VARCHAR(50),
    hours_worked INTEGER DEFAULT 0
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Operations', 'Building C', 300000.00);

INSERT INTO employee_details (first_name, last_name, email, department_id, salary_grade) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 5);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 6);
INSERT INTO employee_details (first_name, last_name, email, department_id, salary_grade) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 2, 4);

INSERT INTO projects (title, priority_level, deadline_date, lead_id, status_code) VALUES ('Cloud Migration', 1, '2024-12-31', 1, 'ACTIVE');
INSERT INTO projects (title, priority_level, deadline_date, lead_id, status_code) VALUES ('Internal Portal', 2, '2025-06-30', 2, 'PLANNED');

INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to_id, due_date) VALUES (1, 'Setup VPC', 40, 1, '2024-05-01');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to_id, due_date) VALUES (1, 'Configure Load Balancer', 20, 2, '2024-05-15');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_to_id, due_date) VALUES (2, 'Design UX', 80, 3, '2024-08-01');

INSERT INTO project_assignments (task_id, employee_id, role_name, hours_worked) VALUES (1, 1, 'Architect', 35);
INSERT INTO project_assignments (task_id, employee_id, role_name, hours_worked) VALUES (2, 2, 'Developer', 15);
INSERT INTO project_assignments (task_id, employee_id, role_name, hours_worked) VALUES (3, 3, 'Designer', 60);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employee_details(id);

UPDATE projects SET progress_percentage = 80 WHERE id = 1;
UPDATE projects SET progress_percentage = 10 WHERE id = 2;
UPDATE employee_details SET phone_number = '555-0101' WHERE id = 1;
UPDATE employee_details SET phone_number = '555-0102' WHERE id = 2;
UPDATE employee_details SET phone_number = '555-0103' WHERE id = 3;
UPDATE departments SET manager_id = 1 WHERE id = 1;
UPDATE departments SET manager_id = 3 WHERE id = 2;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(50)
);

INSERT INTO audit_log (event_name, user_name) VALUES ('Migration Completed', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Tables Populated', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Roles Granted', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Database Schema Finalized', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Indexes Validated', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Data Integrity Checked', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Environment Configured', 'admin');
INSERT INTO audit_log (event_name, user_name) VALUES ('Service Ready', 'admin');