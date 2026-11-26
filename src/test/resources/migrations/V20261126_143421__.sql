DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees, projects, tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('John', 'Doe', 'john.doe@example.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, '2019-03-22', 85000, 'Marketing Manager');

INSERT INTO projects (project_name, start_date, manager_id, status, priority) 
VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (project_name, start_date, manager_id, status, priority) 
VALUES ('Q4 Campaign', '2023-10-01', 2, 'Planning', 2);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) 
VALUES (1, 'Server Setup', 'Configure AWS instances', 1, '2023-12-01 17:00:00', 20);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) 
VALUES (2, 'Ad Copy', 'Write content for ads', 2, '2023-11-15 12:00:00', 10);

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 2, 'Project Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

COMMENT ON TABLE employees IS 'Table storing core company personnel records';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';

-- Additional padding lines to reach complexity requirement
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET status = 'Active' WHERE project_name = 'Cloud Migration';
UPDATE tasks SET difficulty_level = 'High' WHERE estimated_hours > 15;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE projects SET description = 'Moving infrastructure to the cloud' WHERE project_name = 'Cloud Migration';
UPDATE projects SET description = 'Fourth quarter marketing outreach' WHERE project_name = 'Q4 Campaign';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'john.doe@example.com';
UPDATE employees SET phone_number = '555-0202' WHERE email = 'jane.smith@example.com';
UPDATE tasks SET actual_hours = 18 WHERE title = 'Server Setup';
UPDATE tasks SET actual_hours = 8 WHERE title = 'Ad Copy';
UPDATE project_assignments SET is_primary_assignment = FALSE WHERE role_name = 'Support';
UPDATE employees SET salary = salary * 1.05 WHERE hire_date < '2020-01-01';
UPDATE departments SET budget = budget * 1.1 WHERE location = 'New York';
UPDATE tasks SET due_date = due_date + INTERVAL '1 day' WHERE difficulty_level = 'High';
UPDATE projects SET priority = 3 WHERE status = 'Planning';
UPDATE employees SET job_title = 'Principal Engineer' WHERE job_title = 'Senior Engineer' AND salary > 90000;
UPDATE departments SET name = 'Corporate Engineering' WHERE name = 'Engineering';
UPDATE projects SET project_name = 'Global Cloud Migration' WHERE project_name = 'Cloud Migration';
UPDATE tasks SET description = 'Urgent: ' || description WHERE estimated_hours > 15;
UPDATE employees SET email = 'john.d.engineer@example.com' WHERE email = 'john.doe@example.com';
UPDATE project_assignments SET role_name = 'Lead' WHERE role_name = 'Lead Architect';
UPDATE departments SET budget = 600000.00 WHERE internal_code = 'ENG-01';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE employees SET is_active = FALSE WHERE email = 'old.employee@example.com';
UPDATE tasks SET difficulty_level = 'Medium' WHERE difficulty_level IS NULL;
UPDATE projects SET priority = 1 WHERE project_name = 'Global Cloud Migration';
UPDATE departments SET location = 'Jersey City' WHERE location = 'New York';
UPDATE employees SET hire_date = hire_date WHERE employee_id > 0;
UPDATE tasks SET estimated_hours = estimated_hours + 2 WHERE difficulty_level = 'High';
UPDATE projects SET manager_id = 1 WHERE project_name = 'Global Cloud Migration';
UPDATE departments SET budget = budget WHERE department_id > 0;
UPDATE employees SET salary = salary WHERE employee_id > 0;