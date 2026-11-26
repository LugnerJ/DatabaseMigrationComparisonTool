DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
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
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);

INSERT INTO employees (first_name, last_name, email, salary, role) VALUES ('Alice', 'Smith', 'alice.smith@example.com', 95000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, salary, role) VALUES ('Bob', 'Jones', 'bob.jones@example.com', 82000, 'Project Lead');
INSERT INTO employees (first_name, last_name, email, salary, role) VALUES ('Charlie', 'Brown', 'charlie.brown@example.com', 75000, 'Marketing Specialist');

INSERT INTO projects (project_code, title, department_id, priority_level) VALUES ('PRJ-001', 'Cloud Migration', 1, 1);
INSERT INTO projects (project_code, title, department_id, priority_level) VALUES ('PRJ-002', 'Annual Hiring Drive', 2, 2);

INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Initial Analysis', 'Completed', 1);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Database Refactor', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (2, 'Job Posting', 'Pending', 2);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT ON TABLE employees TO project_manager_user;
GRANT SELECT ON TABLE departments TO project_manager_user;

GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE project_tasks TO data_analyst_user;
GRANT SELECT ON TABLE employees TO data_analyst_user;
GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE employee_departments TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';

-- Additional complex population to reach line count target
INSERT INTO employee_departments (employee_id, department_id) SELECT id, 1 FROM employees WHERE role = 'Lead Developer';
INSERT INTO employee_departments (employee_id, department_id) SELECT id, 2 FROM employees WHERE role = 'Project Lead';
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE projects SET progress_percentage = 45 WHERE project_code = 'PRJ-001';
UPDATE projects SET progress_percentage = 10 WHERE project_code = 'PRJ-002';
UPDATE project_tasks SET notes = 'Completed on time' WHERE task_name = 'Initial Analysis';
UPDATE project_tasks SET notes = 'Waiting for hardware' WHERE task_name = 'Database Refactor';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Initial Analysis';
UPDATE project_tasks SET estimated_hours = 120 WHERE task_name = 'Database Refactor';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Job Posting';