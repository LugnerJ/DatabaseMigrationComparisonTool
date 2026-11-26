DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS work_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT, INSERT ON work_logs TO employee_role;

GRANT employee_role TO junior_dev;

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Munich');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Hamburg');

INSERT INTO employees (full_name, email, department_id) VALUES ('Alice Smith', 'alice@example.com', 1);
INSERT INTO employees (full_name, email, department_id) VALUES ('Bob Jones', 'bob@example.com', 1);
INSERT INTO employees (full_name, email, department_id) VALUES ('Charlie Brown', 'charlie@example.com', 2);

INSERT INTO projects (title, start_date, priority_level, status) VALUES ('Cloud Migration', '2024-01-01', 1, 'active');
INSERT INTO projects (title, start_date, priority_level, status) VALUES ('Mobile App', '2024-03-15', 2, 'planned');

INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Setup Database', 'Configure clusters', 20);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Data Migration', 'Sync existing records', 40);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (2, 'Design UI', 'Create wireframes', 30);

INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (1, 1, 8.5);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (1, 2, 7.0);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (2, 1, 4.0);

INSERT INTO employee_profiles (employee_id, bio, skills, years_experience) VALUES (1, 'Senior Cloud Architect', ARRAY['PostgreSQL', 'AWS', 'Python'], 10);
INSERT INTO employee_profiles (employee_id, bio, skills, years_experience) VALUES (2, 'Backend Developer', ARRAY['Go', 'PostgreSQL', 'Docker'], 3);

INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Finalize Security', 'Audit permissions', 15);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (2, 'Setup CI/CD', 'Configure pipelines', 25);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (2, 'API Skeleton', 'Define endpoints', 20);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (1, 'Backup Strategy', 'Automate backups', 10);
INSERT INTO project_tasks (project_id, title, description, estimated_hours) VALUES (2, 'Auth Module', 'JWT implementation', 35);

INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (2, 4, 6.0);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (1, 3, 5.0);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (2, 6, 8.0);

INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (2, 2, 'Lead');

UPDATE employees SET full_name = 'Alice R. Smith' WHERE email = 'alice@example.com';
UPDATE projects SET status = 'in-progress' WHERE title = 'Cloud Migration';
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';

UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 3;

INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Frankfurt');
INSERT INTO employees (full_name, email, department_id) VALUES ('Diana Prince', 'diana@example.com', 3);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (3, 2, 2.0);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (1, 7, 4.0);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (2, 8, 9.0);
INSERT INTO work_logs (employee_id, task_id, hours_worked) VALUES (1, 5, 2.5);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';