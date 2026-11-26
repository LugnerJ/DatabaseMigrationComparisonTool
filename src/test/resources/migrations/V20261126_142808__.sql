DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    commenter_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Design', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Migration Alpha', 'In Progress', 1, 100000);
INSERT INTO projects (project_name, status, priority, budget_allocated) VALUES ('Beta UI Refresh', 'Planned', 2, 50000);
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Database schema design', 40);
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 2, 'API implementation', 80);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 2, 'Initial schema looks good');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT, INSERT ON tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(10);
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_allocation_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
UPDATE employees SET internal_rank = 1 WHERE id = 1;
UPDATE employees SET internal_rank = 2 WHERE id = 2;
UPDATE projects SET client_name = 'Global Logistics Inc' WHERE id = 1;
UPDATE projects SET client_name = 'Design Studio X' WHERE id = 2;
UPDATE tasks SET severity_level = 'High' WHERE id = 1;
UPDATE tasks SET severity_level = 'Medium' WHERE id = 2;
UPDATE departments SET functional_area = 'Technology' WHERE id = 1;
UPDATE departments SET functional_area = 'Creative' WHERE id = 2;
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Unit Testing', 20);
INSERT INTO tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (2, 2, 'Wireframe drafting', 30);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 1, 'Approved design draft');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'Lead Designer');
UPDATE employees SET certifications = 'AWS Certified' WHERE id = 1;
UPDATE employees SET certifications = 'Google UX Design' WHERE id = 2;
UPDATE projects SET tech_stack = 'PostgreSQL, Express' WHERE id = 1;
UPDATE projects SET tech_stack = 'React, Figma' WHERE id = 2;
UPDATE departments SET cost_allocation_rate = 15.5 WHERE id = 1;
UPDATE departments SET cost_allocation_rate = 10.0 WHERE id = 2;