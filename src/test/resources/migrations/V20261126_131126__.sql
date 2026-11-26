DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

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
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 70000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-06-10', 95000, 1);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'Active', 3);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Beta', '2023-06-01', '2024-06-01', 'Planning', 3);

INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Setup CI', 1, 1, '2023-02-01 17:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Database Schema', 1, 2, '2023-02-15 17:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (2, 'Frontend Mockups', 2, 2, '2023-07-01 17:00:00');

INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Developer', 160);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 2, 'Lead', 120);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET priority = 3 WHERE complexity_score > 8;

DELETE FROM project_assignments WHERE hours_allocated = 0;
DELETE FROM tasks WHERE deadline < '2020-01-01';

COMMENT ON TABLE employees IS 'Stores all company personnel data';
COMMENT ON COLUMN employees.email IS 'Primary contact address';
COMMENT ON TABLE projects IS 'Tracks all ongoing company initiatives';

VACUUM ANALYZE departments;
VACUUM ANALYZE employees;
VACUUM ANALYZE projects;
VACUUM ANALYZE tasks;
VACUUM ANALYZE project_assignments;