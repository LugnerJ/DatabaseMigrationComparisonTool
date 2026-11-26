DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS new_app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE new_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO new_app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000.00);
INSERT INTO projects (name, description, start_date, end_date, manager_id) VALUES ('Migration Project', 'Database migration task', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, is_completed) VALUES (1, 'Setup Schema', 'Define table structures', 2, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, details, assigned_to, due_date, is_completed) VALUES (1, 'Run Migration', 'Execute SQL scripts', 2, '2023-02-15', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE employees RENAME COLUMN salary TO annual_salary;

UPDATE employees SET middle_name = 'J' WHERE first_name = 'Alice';
UPDATE projects SET priority_level = 5 WHERE name = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 40.00, actual_hours = 35.50 WHERE title = 'Setup Schema';
UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'Human Resources';

SELECT count(*) FROM employees;
SELECT * FROM projects WHERE priority_level > 3;
SELECT * FROM project_tasks WHERE is_completed = FALSE;
SELECT department_id, sum(annual_salary) FROM employees GROUP BY department_id;
SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT * FROM project_tasks t LEFT JOIN projects p ON t.project_id = p.project_id;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, annual_salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2022-06-01', 60000.00);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_name SET DEFAULT 'Contributor';

COMMENT ON TABLE employees IS 'Stores company staff members';
COMMENT ON TABLE departments IS 'Stores organizational units';
COMMENT ON TABLE projects IS 'Tracks all ongoing projects';

DELETE FROM project_tasks WHERE actual_hours < 0;
UPDATE project_tasks SET is_completed = TRUE WHERE actual_hours IS NOT NULL AND actual_hours > 0;

SELECT * FROM employees WHERE annual_salary > 70000;
SELECT * FROM projects ORDER BY start_date DESC;
SELECT DISTINCT role_name FROM project_members;