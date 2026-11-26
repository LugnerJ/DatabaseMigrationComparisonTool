DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    role VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    budget_limit INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    difficulty_level INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    hours_allocated INTEGER,
    start_assignment TIMESTAMP,
    end_assignment TIMESTAMP,
    is_lead BOOLEAN
);
INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 95000);
INSERT INTO projects (title, status, priority) VALUES ('Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (1, 'Infrastructure Setup', 50);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ALTER COLUMN budget_limit TYPE BIGINT;
ALTER TABLE employees ALTER COLUMN salary TYPE BIGINT;
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Charlie', 'Brown', 'charlie@hr.com');
UPDATE tasks SET completion_percentage = 100 WHERE completion_percentage < 10;
DELETE FROM tasks WHERE title = 'Cleanup';
INSERT INTO projects (title, status) VALUES ('Internal Portal', 'PLANNED');
INSERT INTO tasks (project_id, title) VALUES (2, 'Design Phase');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 2, 80);
UPDATE employees SET role = 'Senior Developer' WHERE first_name = 'Alice';
UPDATE employees SET role = 'System Architect' WHERE first_name = 'Bob';
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'David', 'Miller', 'david@sales.com');
INSERT INTO projects (title, status) VALUES ('Q3 Campaign', 'ACTIVE');
INSERT INTO tasks (project_id, title) VALUES (3, 'Lead Generation');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (3, 3, 20);
UPDATE projects SET priority = 2 WHERE status = 'ACTIVE';
UPDATE departments SET is_active = FALSE WHERE name = 'Marketing';
INSERT INTO tasks (project_id, title) VALUES (1, 'Final Review');
INSERT INTO tasks (project_id, title) VALUES (2, 'Frontend Dev');
INSERT INTO tasks (project_id, title) VALUES (2, 'Backend Dev');
INSERT INTO tasks (project_id, title) VALUES (3, 'CRM Update');
UPDATE tasks SET difficulty_level = 5 WHERE title = 'Infrastructure Setup';
UPDATE tasks SET difficulty_level = 3 WHERE title = 'Design Phase';
UPDATE tasks SET difficulty_level = 8 WHERE title = 'Frontend Dev';
UPDATE tasks SET difficulty_level = 7 WHERE title = 'Backend Dev';
UPDATE tasks SET difficulty_level = 4 WHERE title = 'Lead Generation';
UPDATE tasks SET difficulty_level = 2 WHERE title = 'CRM Update';
UPDATE employees SET office_room = '101' WHERE first_name = 'Alice';
UPDATE employees SET office_room = '102' WHERE first_name = 'Bob';
UPDATE employees SET office_room = '205' WHERE first_name = 'David';
INSERT INTO projects (title, status) VALUES ('Security Audit', 'ON_HOLD');
INSERT INTO tasks (project_id, title) VALUES (4, 'Code Review');
UPDATE tasks SET completion_percentage = 0 WHERE title = 'Code Review';
UPDATE projects SET version_number = '1.0.0' WHERE title = 'Cloud Migration';
UPDATE projects SET version_number = '0.1.0' WHERE title = 'Internal Portal';
UPDATE projects SET version_number = '2.4.0' WHERE title = 'Q3 Campaign';
UPDATE projects SET version_number = '0.0.1' WHERE title = 'Security Audit';
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (5, 'Eve', 'Adams', 'eve@legal.com');
UPDATE employees SET role = 'Legal Counsel' WHERE first_name = 'Eve';
INSERT INTO projects (title, status) VALUES ('Privacy Policy Review', 'PLANNED');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 4, 'Lead Counsel');
UPDATE tasks SET blocker_task_id = 1 WHERE title = 'Final Review';
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Frank', 'Wright', 'frank@eng.com');
UPDATE employees SET role = 'Junior Developer' WHERE first_name = 'Frank';
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 5, 20);
UPDATE departments SET location = 'Building C' WHERE name = 'Sales';
UPDATE departments SET location = 'Building D' WHERE name = 'Legal';
UPDATE departments SET location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET location = 'Building E' WHERE name = 'HR';
INSERT INTO tasks (project_id, title) VALUES (4, 'Log Analysis');
UPDATE tasks SET difficulty_level = 9 WHERE title = 'Log Analysis';
UPDATE tasks SET completion_percentage = 0 WHERE title = 'Log Analysis';
UPDATE projects SET owner_team = 'Cloud Team' WHERE title = 'Cloud Migration';
UPDATE projects SET owner_team = 'Dev Team' WHERE title = 'Internal Portal';
UPDATE projects SET owner_team = 'Marketing' WHERE title = 'Q3 Campaign';
UPDATE projects SET owner_team = 'SecOps' WHERE title = 'Security Audit';
UPDATE projects SET owner_team = 'Legal' WHERE title = 'Privacy Policy Review'