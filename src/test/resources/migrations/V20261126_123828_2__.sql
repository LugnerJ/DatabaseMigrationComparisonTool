DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT,
    tags TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Diana', 'Evans', 'diana@company.com', 2, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Evan', 'Frank', 'evan@company.com', 3, 70000);

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Alpha System', 'Build internal software', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Beta Campaign', 'Marketing rollout', '2023-02-01', 3, 'Planning');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Gamma Migration', 'Move to cloud', '2023-03-01', 1, 'Completed');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Delta HR portal', 'New recruitment site', '2023-04-01', 5, 'In Progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Epsilon Sales DB', 'Optimize queries', '2023-05-01', 2, 'Planning');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Schema design', 1, 1, 40);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'API docs', 2, 2, 20);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (2, 'Ad copy', 1, 3, 30);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (3, 'Backup DB', 1, 2, 10);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (4, 'Form styling', 2, 5, 25);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

UPDATE projects SET priority_level = 1 WHERE status = 'In Progress';
UPDATE projects SET priority_level = 2 WHERE status = 'Planning';
UPDATE projects SET priority_level = 3 WHERE status = 'Completed';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN is_confidential SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN archived SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_remote_friendly SET DEFAULT TRUE;

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 1, 'Owner');