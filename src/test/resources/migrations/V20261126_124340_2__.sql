DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS auditor_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    performance_score FLOAT,
    address TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    difficulty_rating INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(200),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_client_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score FLOAT;
ALTER TABLE projects ADD COLUMN audit_trail_json TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to_employee_id INTEGER;
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE departments ADD COLUMN headquarters_address TEXT;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;

INSERT INTO departments (name, budget, location, is_active) VALUES ('Engineering', 5000000, 'New York', TRUE);
INSERT INTO departments (name, budget, location, is_active) VALUES ('Human Resources', 1000000, 'San Francisco', TRUE);
INSERT INTO departments (name, budget, location, is_active) VALUES ('Sales', 2500000, 'Chicago', TRUE);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'rbrown@example.com', 1, 105000);

INSERT INTO projects (title, description, priority_level, status) VALUES ('Migration Alpha', 'Database upgrade task', 1, 'In-Progress');
INSERT INTO projects (title, description, priority_level, status) VALUES ('Frontend Revamp', 'Design system update', 2, 'Pending');
INSERT INTO projects (title, description, priority_level, status) VALUES ('Security Audit', 'General infrastructure check', 1, 'Active');

INSERT INTO tasks (project_id, title, estimated_hours, difficulty_rating) VALUES (1, 'Schema Creation', 10, 5);
INSERT INTO tasks (project_id, title, estimated_hours, difficulty_rating) VALUES (1, 'Data Insertion', 20, 3);
INSERT INTO tasks (project_id, title, estimated_hours, difficulty_rating) VALUES (2, 'CSS Refactoring', 40, 8);
INSERT INTO tasks (project_id, title, estimated_hours, difficulty_rating) VALUES (3, 'Vulnerability Scanning', 15, 9);
INSERT INTO tasks (project_id, title, estimated_hours, difficulty_rating) VALUES (3, 'Report Generation', 5, 2);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (3, 1, 'Backend Engineer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'HR Liaison');

UPDATE employees SET performance_score = 4.5 WHERE employee_id = 1;
UPDATE employees SET performance_score = 4.8 WHERE employee_id = 2;
UPDATE employees SET performance_score = 4.2 WHERE employee_id = 3;

UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 90 WHERE project_id = 3;

UPDATE tasks SET priority_label = 'High' WHERE difficulty_rating > 7;
UPDATE tasks SET priority_label = 'Medium' WHERE difficulty_rating BETWEEN 4 AND 7;
UPDATE tasks SET priority_label = 'Low' WHERE difficulty_rating < 4;

UPDATE departments SET total_headcount = 50 WHERE name = 'Engineering';
UPDATE departments SET total_headcount = 15 WHERE name = 'Human Resources';
UPDATE departments SET total_headcount = 30 WHERE name = 'Sales';