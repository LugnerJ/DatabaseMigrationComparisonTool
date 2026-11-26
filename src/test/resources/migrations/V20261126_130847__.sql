DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50) NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON employees, departments, projects, project_members, project_tasks TO data_analyst;

INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'London', 2500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Human Resources', 'Berlin', 1000000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 92000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 78000.00);

INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-01', 'in-progress');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Brand Refresh', 2, '2023-03-15', 'planned');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed) VALUES (1, 'Setup VPC', 1, 1, TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed) VALUES (1, 'Configure Load Balancers', 2, 2, FALSE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed) VALUES (2, 'Draft Content Strategy', 3, 1, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 40;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;

INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (1, 'Finalize Security Audit', 1, 3, FALSE, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (2, 'Create Social Media Assets', 3, 2, FALSE, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (1, 'Optimize Database Indices', 2, 2, FALSE, 15);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (2, 'Website Mockup Design', 3, 3, FALSE, 50);

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'not-started';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Member';

UPDATE employees SET middle_name = 'Ann' WHERE first_name = 'Alice';
UPDATE employees SET middle_name = 'James' WHERE first_name = 'Bob';
UPDATE employees SET middle_name = 'Lee' WHERE first_name = 'Charlie';

UPDATE projects SET priority_level = 1 WHERE project_name = 'Cloud Migration';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Brand Refresh';

UPDATE departments SET internal_code = 'ENG-01' WHERE department_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE department_name = 'Marketing';
UPDATE departments SET internal_code = 'HR-01' WHERE department_name = 'Human Resources';

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('David', 'Wilson', 'david@company.com', 65000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Eve', 'Brown', 'eve@company.com', 72000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Frank', 'Miller', 'frank@company.com', 81000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Grace', 'Taylor', 'grace@company.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Hank', 'Anderson', 'hank@company.com', 55000.00);

UPDATE employees SET salary = salary * 1.05 WHERE salary < 70000;
UPDATE projects SET end_date = '2024-12-31' WHERE status = 'in-progress';

ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE employees ADD COLUMN start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (1, 'Refactor Legacy Code', 2, 4, FALSE, 120);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (1, 'Setup Monitoring Alerts', 2, 2, FALSE, 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (2, 'Email Campaign Launch', 3, 1, FALSE, 30);
INSERT INTO project_tasks (project_id, task_description, assigned_to, priority, is_completed, estimated_hours) VALUES (1, 'Data Backup Test', 1, 1, FALSE, 5);

UPDATE projects SET status = 'completed' WHERE project_id = 2 AND status = 'planned';

REVOKE ALL PRIVILEGES ON TABLE employees FROM data_analyst;
GRANT SELECT ON employees TO data_analyst;

ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;

COMMIT;