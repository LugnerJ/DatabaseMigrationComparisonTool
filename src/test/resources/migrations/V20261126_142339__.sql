DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE,
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    description TEXT,
    assigned_to INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(100)
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location_code CHAR(3);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'LAX');
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 150000.00, 'CHI');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'jdoe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2);
INSERT INTO projects (title, deadline, priority, status) VALUES ('Cloud Migration', '2025-12-31', 1, 'In Progress');
INSERT INTO projects (title, deadline, priority, status) VALUES ('Website Redesign', '2025-06-01', 2, 'Planning');
INSERT INTO project_tasks (project_id, description, assigned_to, estimated_hours) VALUES (1, 'Database Schema Setup', 1, 40);
INSERT INTO project_tasks (project_id, description, assigned_to, estimated_hours) VALUES (1, 'API Documentation', 2, 20);
INSERT INTO project_tasks (project_id, description, assigned_to, estimated_hours) VALUES (2, 'Design Mockups', 3, 60);
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience, internal_rank) VALUES (1, 'Senior Backend Engineer', '{"Java", "SQL", "Docker"}', 10, 5);
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience, internal_rank) VALUES (2, 'Frontend Developer', '{"React", "CSS", "TypeScript"}', 5, 3);
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience, internal_rank) VALUES (3, 'Marketing Lead', '{"SEO", "Content", "Analytics"}', 8, 4);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Support Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Project Coordinator');
UPDATE employees SET middle_name = 'Q' WHERE id = 1;
UPDATE employees SET middle_name = 'A' WHERE id = 2;
UPDATE employees SET middle_name = 'B' WHERE id = 3;
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE projects SET manager_id = 1 WHERE id = 1;
UPDATE projects SET manager_id = 3 WHERE id = 2;
UPDATE project_tasks SET actual_hours = 10 WHERE id = 1;
UPDATE project_tasks SET actual_hours = 5 WHERE id = 2;
UPDATE departments SET budget = budget * 1.10 WHERE id = 1;
UPDATE departments SET budget = budget * 1.05 WHERE id = 2;
UPDATE departments SET budget = budget * 1.02 WHERE id = 3;
UPDATE employee_profiles SET internal_rank = internal_rank + 1 WHERE years_experience > 7;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN creation_reason VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 30;
UPDATE project_tasks SET priority_level = 'Low' WHERE estimated_hours <= 30;
INSERT INTO projects (title, deadline, priority, status, progress_percentage) VALUES ('Data Pipeline', '2026-01-01', 3, 'Pending', 0);
INSERT INTO project_tasks (project_id, description, assigned_to, estimated_hours, priority_level) VALUES (3, 'Extraction Logic', 1, 100, 'High');
UPDATE project_assignments SET role = 'Senior Lead' WHERE role = 'Lead Developer';
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
UPDATE departments SET department_head_id = 1 WHERE id = 1;
UPDATE departments SET department_head_id = 3 WHERE id = 2;
UPDATE departments SET department_head_id = 2 WHERE id = 3;
ALTER TABLE employees ADD COLUMN status_code VARCHAR(10);
UPDATE employees SET status_code = 'FULL' WHERE active = TRUE;
UPDATE employees SET status_code = 'PART' WHERE active = FALSE;
INSERT INTO projects (title, deadline, priority, status) VALUES ('Temporary Cleanup', '2024-12-31', 5, 'Closed');
UPDATE projects SET creation_reason = 'Quarterly audit cleanup' WHERE title = 'Temporary Cleanup';
ALTER TABLE employee_profiles ADD COLUMN certification_count INTEGER DEFAULT 0;
UPDATE employee_profiles SET certification_count = 2 WHERE years_experience > 5;
ALTER TABLE project_tasks ADD COLUMN status_id INTEGER DEFAULT 0;
UPDATE project_tasks SET status_id = 1 WHERE is_completed = TRUE;
UPDATE project_tasks SET status_id = 0 WHERE is_completed = FALSE;