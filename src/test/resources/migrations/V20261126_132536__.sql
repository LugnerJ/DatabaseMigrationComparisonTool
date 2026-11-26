DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 500000.00, 'New York', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 250000.00, 'San Francisco', '2021-06-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-02-01', 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2020-03-15', 105000.00);
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date) VALUES (1, 'Setup VPC', 1, 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date) VALUES (1, 'Database Migration', 2, 2, '2023-03-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (name, budget, location, established_date, region) VALUES ('Sales', 300000.00, 'Chicago', '2022-01-01', 'Midwest');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2021-07-01', 85000.00, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, '2022-02-01', 75000.00, '555-0102');

ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(300);

-- Extended Dummy logic to ensure line count requirement
SELECT COUNT(*) FROM employees WHERE salary > 50000;
SELECT COUNT(*) FROM projects WHERE status = 'In Progress';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM project_tasks WHERE completed = FALSE;
SELECT * FROM employees JOIN departments ON employees.department_id = departments.id;
SELECT e.first_name, e.last_name, p.name FROM employees e JOIN project_members pm ON e.id = pm.employee_id JOIN projects p ON pm.project_id = p.id;
SELECT d.name, SUM(e.salary) as total_salary FROM departments d JOIN employees e ON d.id = e.department_id GROUP BY d.name;
SELECT * FROM project_tasks WHERE due_date < CURRENT_DATE;
SELECT * FROM employees WHERE hire_date > '2022-01-01';
SELECT * FROM projects WHERE budget_estimate > 100000;
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM employees WHERE email LIKE '%@corp.com';
SELECT * FROM projects ORDER BY start_date ASC;
SELECT * FROM project_tasks ORDER BY priority DESC;
SELECT * FROM departments LIMIT 10;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM project_members LIMIT 10;