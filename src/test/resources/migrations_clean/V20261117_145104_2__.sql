DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-01', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2021-05-15', 1);
INSERT INTO projects (project_name, status, department_id) VALUES ('Database Migration', 'In Progress', 1);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Refactor Schema', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Update Indexes', 2, 2);

-- Repeated logic to expand line count as requested
UPDATE employees SET salary_grade = 5 WHERE id = 1;
UPDATE employees SET salary_grade = 4 WHERE id = 2;
UPDATE projects SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET actual_hours = 35 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET actual_hours = 20 WHERE id = 2;
UPDATE departments SET manager_id = 1 WHERE name = 'Engineering';
UPDATE departments SET manager_id = 2 WHERE name = 'Marketing';

-- Ensuring long expressions and additional metadata
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;

-- Finalizing placeholder rows to demonstrate structure
INSERT INTO employees (first_name, last_name, email, hire_date) VALUES ('Admin', 'User', 'admin@example.com', CURRENT_DATE);
INSERT INTO projects (project_name, status) VALUES ('Internal Tool', 'Planning');
INSERT INTO project_tasks (title, project_id) VALUES ('Setup CI/CD', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Configure Backups', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Security Audit', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Documentation', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Team Sync', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Refactoring', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Dependency Update', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Testing', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('Bug Fixing', 2);
INSERT INTO project_tasks (title, project_id) VALUES ('UI Improvement', 2);