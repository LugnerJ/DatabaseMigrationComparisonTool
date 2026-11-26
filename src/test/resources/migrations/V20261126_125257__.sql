DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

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
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_name VARCHAR(100)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 300000);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'London', 400000);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Berlin', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Wilson', 'david@company.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 95000);

INSERT INTO projects (project_name, priority, status) VALUES ('Cloud Migration', 1, 'In Progress');
INSERT INTO projects (project_name, priority, status) VALUES ('Web Redesign', 2, 'Planning');
INSERT INTO projects (project_name, priority, status) VALUES ('Data Pipeline', 1, 'In Progress');
INSERT INTO projects (project_name, priority, status) VALUES ('API Integration', 3, 'Completed');
INSERT INTO projects (project_name, priority, status) VALUES ('Mobile App', 2, 'On Hold');

INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Setup AWS', 'Configure VPC and subnets');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Migrate DB', 'Transfer data from local to RDS');
INSERT INTO project_tasks (project_id, title, description) VALUES (2, 'Design UI', 'Create wireframes for homepage');
INSERT INTO project_tasks (project_id, title, description) VALUES (3, 'Schema Design', 'Define table structure');
INSERT INTO project_tasks (project_id, title, description) VALUES (4, 'OAuth Setup', 'Implement Auth0');

INSERT INTO project_assignments (employee_id, task_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, task_id, role_name) VALUES (2, 1, 'Support');
INSERT INTO project_assignments (employee_id, task_id, role_name) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (employee_id, task_id, role_name) VALUES (3, 3, 'Designer');
INSERT INTO project_assignments (employee_id, task_id, role_name) VALUES (2, 4, 'Engineer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE projects SET estimated_hours = 100 WHERE project_name = 'Cloud Migration';
UPDATE projects SET actual_hours = 80 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET priority_level = 1 WHERE title = 'Setup AWS';

ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN city VARCHAR(50);

UPDATE employees SET country = 'USA', city = 'New York' WHERE department_id = 1;
UPDATE employees SET country = 'USA', city = 'San Francisco' WHERE department_id = 2;
UPDATE employees SET country = 'USA', city = 'Chicago' WHERE department_id = 3;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'HR';
UPDATE departments SET internal_code = 'FIN01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'OPS01' WHERE name = 'Operations';

ALTER TABLE employees ADD COLUMN experience_years INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

UPDATE employees SET experience_years = 5 WHERE salary > 80000;
UPDATE employees SET experience_years = 3 WHERE salary <= 80000;
UPDATE project_assignments SET completion_percentage = 100 WHERE approved_by_manager = FALSE;
UPDATE project_assignments SET completion_percentage = 0 WHERE approved_by_manager = TRUE;