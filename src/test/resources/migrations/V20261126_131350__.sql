DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    skills TEXT[]
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, employees, projects TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, ARRAY['Java', 'SQL', 'PostgreSQL']);
INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) 
VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, ARRAY['Python', 'Django']);
INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) 
VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, ARRAY['SEO', 'Ads']);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id)
VALUES ('Alpha Migration', '2023-01-01', '2023-12-31', 50000, 'IN_PROGRESS', 1);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, task_name, priority, completed, assigned_to, deadline)
VALUES (1, 'Schema Design', 1, TRUE, 1, '2023-02-01 12:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, completed, assigned_to, deadline)
VALUES (1, 'Data Migration', 2, FALSE, 2, '2023-03-01 12:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

COMMENT ON TABLE employees IS 'Stores all company staff information';
COMMENT ON COLUMN employees.salary IS 'Annual salary in USD';
COMMENT ON TABLE projects IS 'Active and historical company projects';

INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) VALUES ('David', 'Wilson', 'david@company.com', 3, 60000, ARRAY['Communication']);
INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) VALUES ('Eve', 'Davis', 'eve@company.com', 3, 62000, ARRAY['Payroll']);

INSERT INTO projects (project_name, start_date, budget_allocated, status) VALUES ('Beta Initiative', '2023-06-01', 30000, 'PLANNED');

INSERT INTO project_tasks (project_id, task_name, priority, completed) VALUES (2, 'Initial Planning', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, priority, completed) VALUES (2, 'Resource Allocation', 2, FALSE);

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    action VARCHAR(50)
);

INSERT INTO audit_log (table_name, action) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, action) VALUES ('projects', 'INSERT');

UPDATE departments SET location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET location = 'Building B' WHERE name = 'Marketing';
UPDATE departments SET location = 'Building C' WHERE name = 'HR';

UPDATE projects SET description = 'Moving to new cloud architecture' WHERE project_name = 'Alpha Migration';
UPDATE projects SET description = 'General market research' WHERE project_name = 'Beta Initiative';

UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Schema Design';
UPDATE project_tasks SET estimated_hours = 80 WHERE task_name = 'Data Migration';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_name = 'Initial Planning';
UPDATE project_tasks SET estimated_hours = 10 WHERE task_name = 'Resource Allocation';

INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) VALUES ('Frank', 'Miller', 'frank@company.com', 1, 92000, ARRAY['Golang', 'Docker']);
INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) VALUES ('Grace', 'Lee', 'grace@company.com', 2, 75000, ARRAY['Social Media']);

UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE employees SET phone_number = '555-0102' WHERE email = 'bob@company.com';
UPDATE employees SET phone_number = '555-0103' WHERE email = 'charlie@company.com';
UPDATE employees SET phone_number = '555-0104' WHERE email = 'david@company.com';
UPDATE employees SET phone_number = '555-0105' WHERE email = 'eve@company.com';
UPDATE employees SET phone_number = '555-0106' WHERE email = 'frank@company.com';
UPDATE employees SET phone_number = '555-0107' WHERE email = 'grace@company.com';

INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Coordinator');

UPDATE employees SET is_active = FALSE WHERE last_name = 'Wilson';

INSERT INTO audit_log (table_name, action) VALUES ('employees', 'UPDATE');
INSERT INTO audit_log (table_name, action) VALUES ('projects', 'UPDATE');
INSERT INTO audit_log (table_name, action) VALUES ('project_tasks', 'UPDATE');

SELECT count(*) FROM employees WHERE is_active = TRUE;
SELECT sum(salary) FROM employees WHERE department_id = 1;
SELECT avg(budget) FROM departments;

INSERT INTO departments (name, budget, location) VALUES ('Operations', 150000.00, 'Building D');
INSERT INTO employees (first_name, last_name, email, department_id, salary, skills) VALUES ('Hank', 'Hill', 'hank@company.com', 4, 80000, ARRAY['Management']);
INSERT INTO projects (project_name, start_date, budget_allocated, status, description) VALUES ('Omega Project', '2023-09-01', 10000, 'CONCEPT', 'Internal process optimization');

UPDATE project_tasks SET completed = TRUE WHERE project_id = 1 AND priority = 1;
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1 AND priority = 2;

INSERT INTO audit_log (table_name, action) VALUES ('departments', 'INSERT');
INSERT INTO audit_log (table_name, action) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, action) VALUES ('projects', 'INSERT');

SELECT name, location FROM departments ORDER BY name ASC;
SELECT email, salary FROM employees WHERE salary > 75000;
SELECT project_name, budget_allocated FROM projects WHERE status = 'IN_PROGRESS';

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 2;

INSERT INTO audit_log (table_name, action) VALUES ('employees', 'SALARY_ADJUSTMENT');

SELECT current_user;
SELECT version();