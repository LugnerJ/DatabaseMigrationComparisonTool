DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 150000, 'Seattle');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'j.doe@company.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.s@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'a.brown@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'White', 'b.white@company.com', 3, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Green', 'c.green@company.com', 4, 70000);

INSERT INTO projects (project_name, priority, description) VALUES ('Cloud Migration', 1, 'Migrating on-prem servers to AWS');
INSERT INTO projects (project_name, priority, description) VALUES ('Mobile App Redesign', 2, 'UI/UX refresh for iOS and Android');
INSERT INTO projects (project_name, priority, description) VALUES ('Internal Portal', 3, 'New HR self-service portal');

INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (1, 'Database Schema', 'Define schema for RDS', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (1, 'IAM Roles', 'Configure AWS IAM roles', 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (2, 'Logo Design', 'Create vector assets', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);

INSERT INTO departments (name, budget, location) VALUES ('R&D', 1000000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000, 'Washington');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000, 'Denver');
INSERT INTO departments (name, budget, location) VALUES ('IT', 350000, 'Austin');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Black', 'e.black@company.com', 5, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Blue', 'f.blue@company.com', 6, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Gray', 'g.gray@company.com', 7, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Red', 'h.red@company.com', 8, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Ivy', 'Yellow', 'i.yellow@company.com', 9, 90000);

INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (3, 'Security Audit', 'Penetration testing', 4);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (2, 'API Integration', 'Connect backend to frontend', 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (3, 'Deployment', 'Automate CI/CD pipeline', 1);

UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE salary < 80000;
UPDATE projects SET status = 'In Progress' WHERE priority < 3;
UPDATE projects SET status = 'Planned' WHERE priority >= 3;

ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE project_tasks SET priority_level = 1 WHERE title LIKE '%Database%';
UPDATE project_tasks SET priority_level = 2 WHERE title LIKE '%Audit%';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Cloud Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Backend Dev');

COMMENT ON TABLE employees IS 'Table storing core company personnel records';
COMMENT ON TABLE projects IS 'Registry of ongoing business projects';
COMMENT ON TABLE departments IS 'Organizational unit structure';

ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;

UPDATE employees SET years_experience = 5 WHERE salary > 85000;
UPDATE employees SET years_experience = 2 WHERE salary <= 85000;

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);

INSERT INTO projects (project_name, priority, description, status) VALUES ('AI Research', 1, 'Deep learning model implementation', 'Initiated');

UPDATE project_tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 30 WHERE project_id = 3;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user;