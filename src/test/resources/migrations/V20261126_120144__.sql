DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, NOW());
INSERT INTO departments VALUES (2, 'Design', 'Building B', 250000.00, NOW());
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, 90000, '2020-01-01');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 1, 95000, '2019-05-15');
INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects VALUES (2, 'Frontend Redesign', '2023-06-01', '2023-09-01', 2);
INSERT INTO project_tasks VALUES (1, 1, 'Schema Design', 1, 'Create initial database schema');
INSERT INTO project_tasks VALUES (2, 1, 'Data Migration', 2, 'Migrate existing user records');
INSERT INTO project_tasks VALUES (3, 2, 'UI Components', 1, 'Develop reusable button components');
INSERT INTO project_assignments VALUES (1, 1, 1, 'Lead Architect', NOW());
INSERT INTO project_assignments VALUES (2, 2, 2, 'DBA', NOW());
INSERT INTO project_assignments VALUES (3, 2, 3, 'Frontend Dev', NOW());
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
INSERT INTO departments (department_id, name, location, budget, created_at, internal_code) VALUES (3, 'HR', 'Building C', 100000.00, NOW(), 'HR001');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date, phone_number, active) VALUES (3, 'Alice', 'Brown', 'alice@example.com', 3, 70000, '2021-02-20', '555-0101', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (3, 'Employee Portal', '2023-07-01', '2024-01-01', 3, 'IN_PROGRESS', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority, description, estimated_hours, deadline) VALUES (4, 3, 'Backend API', 1, 'Create REST endpoints', 40, '2023-10-01');
INSERT INTO project_assignments (assignment_id, employee_id, task_id, role_name, assigned_date, skill_level) VALUES (4, 3, 4, 'HR Analyst', NOW(), 5);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < '2023-08-01';
UPDATE project_tasks SET priority = 3 WHERE priority = 1 AND estimated_hours > 50;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
DELETE FROM project_assignments WHERE role_name = 'Intern';
DELETE FROM project_tasks WHERE title = 'Legacy task';
DELETE FROM projects WHERE project_name = 'Obsolete Project';
DELETE FROM employees WHERE email = 'old@example.com';
DELETE FROM departments WHERE internal_code = 'DEPRECATED';