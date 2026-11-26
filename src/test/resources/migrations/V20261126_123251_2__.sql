DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    estimated_hours INT,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 92000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Robert', 'Brown', 'robert.brown@company.com', '2021-06-10', 75000.00, 2);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'active', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Brand Refresh', '2023-05-01', '2023-08-30', 'in-progress', 3);

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (1, 'Design architecture', 1, 40, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (1, 'Database migration', 2, 80, '2023-04-01 17:00:00');
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, deadline) VALUES (2, 'Design logos', 1, 20, '2023-06-01 17:00:00');

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);

UPDATE employees SET middle_name = 'Alan' WHERE emp_id = 1;
UPDATE projects SET internal_code = 'CM-2023' WHERE project_id = 1;
UPDATE departments SET phone_number = '555-0100' WHERE dept_id = 1;

COMMIT;