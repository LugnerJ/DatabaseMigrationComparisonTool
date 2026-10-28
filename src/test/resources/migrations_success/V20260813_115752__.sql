DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2023-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, '2023-02-20', 92000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completed) VALUES (1, 'Refactor Database', 1, '2024-06-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Chicago', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@example.com', 2, '2023-03-10', 70000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana@example.com', 3, '2023-04-05', 75000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Eve', 'Foster', 'eve@example.com', 4, '2023-05-12', 95000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('AI Research', '2024-02-01', '2025-02-01', 'Planning');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Marketing Campaign', '2024-03-01', '2024-09-01', 'In Progress');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 2, 'Researcher');
INSERT INTO project_members (project_id, emp_id, role) VALUES (3, 3, 'Coordinator');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completed) VALUES (2, 'Train Model', 2, '2024-08-01', FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completed) VALUES (3, 'Ad Placement', 3, '2024-07-15', TRUE);

ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;

INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Austin', 400000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Frank', 'Green', 'frank@example.com', 5, '2023-06-01', 65000.00);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Sales Expansion', '2024-04-01', '2024-12-01', 'Active');
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completed) VALUES (4, 'Lead Gen', 5, '2024-09-01', FALSE);

UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);

INSERT INTO departments (dept_name, location, budget) VALUES ('Legal', 'Washington', 200000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Grace', 'Hill', 'grace@example.com', 6, '2023-07-01', 110000.00);

UPDATE employees SET performance_rating = 5 WHERE emp_id = 1;
UPDATE employees SET performance_rating = 4 WHERE emp_id = 2;
UPDATE employees SET performance_rating = 3 WHERE emp_id = 3;

ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);

INSERT INTO departments (dept_name, location, budget) VALUES ('Support', 'Seattle', 180000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Henry', 'Irving', 'henry@example.com', 7, '2023-08-01', 55000.00);

UPDATE projects SET category = 'IT' WHERE project_id IN (1, 2);
UPDATE projects SET category = 'Operations' WHERE project_id IN (3, 4);

ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);

INSERT INTO departments (dept_name, location, budget) VALUES ('Logistics', 'Denver', 220000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Ivy', 'Jones', 'ivy@example.com', 8, '2023-09-01', 62000.00);

UPDATE employees SET office_building = 'Building A' WHERE dept_id IN (1, 2, 3);
UPDATE employees SET office_building = 'Building B' WHERE dept_id IN (4, 5, 6);
UPDATE employees SET office_building = 'Building C' WHERE dept_id IN (7, 8);

ALTER TABLE projects ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO departments (dept_name, location, budget) VALUES ('R&D', 'Austin', 600000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jack', 'King', 'jack@example.com', 9, '2023-10-01', 120000.00);

UPDATE projects SET difficulty_level = 3 WHERE status = 'In Progress';
UPDATE projects SET difficulty_level = 5 WHERE status = 'Completed';

ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Kelly', 'Lane', 'kelly@example.com', 9, '2023-11-01', 115000.00);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completed, estimated_hours) VALUES (2, 'Review Code', 4, '2024-08-15', FALSE, 40);

UPDATE departments SET contact_email = 'hr@example.com' WHERE dept_name = 'HR';
UPDATE departments SET contact_email = 'finance@example.com' WHERE dept_name = 'Finance';
UPDATE departments SET contact_email = 'legal@example.com' WHERE dept_name = 'Legal';

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'Private';

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Liam', 'Miller', 'liam@example.com', 1, '2023-12-01', 88000.00);
INSERT INTO projects (project_name, start_date, end_date, status, category, difficulty_level) VALUES ('Security Audit', '2024-05-01', '2024-07-01', 'Planning', 'IT', 4);

UPDATE projects SET visibility = 'Public' WHERE category = 'IT';
UPDATE projects SET visibility = 'Internal' WHERE category = 'Operations';

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10) DEFAULT 'Medium';
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER REFERENCES employees(emp_id);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Mia', 'Nelson', 'mia@example.com', 5, '2024-01-01', 72000.00);
INSERT INTO project_members (project_id, emp_id, role) VALUES (4, 7, 'Sales Lead');

UPDATE project_tasks SET priority_level = 'High' WHERE estimated_hours > 50;
UPDATE project_tasks SET priority_level = 'Low' WHERE estimated_hours < 10;

ALTER TABLE employees ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Noah', 'Olsen', 'noah@example.com', 2, '2024-02-01', 68000.00);
INSERT INTO projects (project_name, start_date, end_date, status, category, visibility) VALUES ('Market Research', '2024-06-01', '2024-10-01', 'Planning', 'Marketing', 'Internal');

UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 4 WHERE project_id = 2;
UPDATE projects SET owner_id = 3 WHERE project_id = 3;
UPDATE projects SET owner_id = 7 WHERE project_id = 4;

ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Olivia', 'Perez', 'olivia@example.com', 3, '2024-03-01', 77000.00);
INSERT INTO projects (project_name, start_date, end_date, status, category, visibility) VALUES ('Legal Review', '2024-07-01', '2024-12-31', 'Planning', 'Legal', 'Private');

UPDATE departments SET website_url = 'https://engineering.example.com' WHERE dept_name = 'Engineering';
UPDATE departments SET website_url = 'https://marketing.example.com' WHERE dept_name = 'Marketing';

ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Paul', 'Quinn', 'paul@example.com', 7, '2024-04-01', 58000.00);

UPDATE projects SET completion_percentage = 100 WHERE status = 'Completed';
UPDATE projects SET completion_percentage = 25 WHERE status = 'In Progress';

ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Quinn', 'Reed', 'quinn@example.com', 4, '2024-05-01', 97000.00);

UPDATE project_tasks SET impact_score = 10 WHERE priority_level = 'High';
UPDATE project_tasks SET impact_score = 5 WHERE priority_level = 'Medium';
UPDATE project_tasks SET impact_score = 1 WHERE priority_level = 'Low'