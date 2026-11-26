DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    rank_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 0
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'pending',
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Berlin');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 3);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 2);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, rank_level) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-10', 65000.00, 2);
INSERT INTO projects (department_id, title, description, start_date, priority) VALUES (1, 'Cloud Migration', 'Migrate all servers to AWS', '2023-01-01', 5);
INSERT INTO projects (department_id, title, description, start_date, priority) VALUES (2, 'Brand Overhaul', 'Update logo and color scheme', '2023-06-01', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, status) VALUES (1, 1, 'Architecture Design', 40, 'completed');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, status) VALUES (1, 2, 'Data Sync', 80, 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, status) VALUES (2, 3, 'Market Research', 20, 'pending');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Designer');
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE rank_level > 2;
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Market Research';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DEPT-00';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 300000.00, 'Tokyo', 'SLS-01');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, rank_level, phone_number) VALUES (3, 'David', 'Miller', 'david@company.com', '2022-05-20', 60000.00, 1, '555-0101');
INSERT INTO projects (department_id, title, description, start_date, priority, is_confidential) VALUES (3, 'Global Expansion', 'Target APAC market', '2023-09-01', 4, TRUE);
UPDATE projects SET end_date = '2024-12-31' WHERE title = 'Cloud Migration';
UPDATE employees SET rank_level = rank_level + 1 WHERE email = 'bob@company.com';
DELETE FROM project_tasks WHERE status = 'cancelled';
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours, status, priority_level) VALUES (3, 4, 'Regional Setup', 100, 'pending', 3);
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
UPDATE projects SET manager_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET manager_id = 3 WHERE title = 'Brand Overhaul';
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(id);
UPDATE departments SET head_of_department_id = 1 WHERE name = 'Engineering';
UPDATE departments SET head_of_department_id = 3 WHERE name = 'Marketing';
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
UPDATE project_tasks SET category = 'IT' WHERE project_id = 1;
UPDATE project_tasks SET category = 'Creative' WHERE project_id = 2;
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status, priority_level, category) VALUES (3, 'Legal Review', 15, 'pending', 2, 'Legal');
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20) DEFAULT 'full-time';
UPDATE employees SET employment_status = 'contract' WHERE email = 'david@company.com';
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America' WHERE location = 'New York';
UPDATE departments SET region = 'Europe' WHERE location = 'London';
UPDATE departments SET region = 'Europe' WHERE location = 'Berlin';
UPDATE departments SET region = 'Asia' WHERE location = 'Tokyo';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 50000.00 WHERE title = 'Cloud Migration';
UPDATE projects SET budget_estimate = 20000.00 WHERE title = 'Brand Overhaul';
UPDATE projects SET budget_estimate = 100000.00 WHERE title = 'Global Expansion';
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
UPDATE project_assignments SET duration_days = 365 WHERE role_name = 'Lead Architect';
UPDATE project_assignments SET duration_days = 180 WHERE role_name = 'Developer';
UPDATE project_assignments SET duration_days = 90 WHERE role_name = 'Designer';
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role_name SET NOT NULL;
INSERT INTO departments (name, budget, location, internal_code, region) VALUES ('IT Support', 100000.00, 'Dublin', 'ITS-01', 'Europe');
UPDATE employees SET department_id = 5 WHERE email = 'charlie@company.com';
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
UPDATE project_tasks SET deadline = '2023-12-31' WHERE task_name = 'Architecture Design';
UPDATE project_tasks SET deadline = '2024-06-30' WHERE task_name = 'Data Sync';
UPDATE project_tasks SET deadline = '2023-11-15' WHERE task_name = 'Market Research';
UPDATE project_tasks SET deadline = '2024-01-15' WHERE task_name = 'Regional Setup';
INSERT INTO project_assignments (project_id, employee_id, role_name, duration_days) VALUES (3, 4, 'Project Lead', 200);
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.03 WHERE department_id = 2;
DELETE FROM project_tasks WHERE estimated_hours < 5;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
UPDATE projects SET tags = 'infrastructure,cloud,aws' WHERE title = 'Cloud Migration';
UPDATE projects SET tags = 'marketing,rebrand,design' WHERE title = 'Brand Overhaul';
UPDATE projects SET tags = 'expansion,asia,business' WHERE title = 'Global Expansion';
ALTER TABLE employees ADD COLUMN address TEXT;
UPDATE employees SET address = '123 Main St, New York' WHERE first_name = 'Alice';
UPDATE employees SET address = '456 High St, London' WHERE first_name = 'Charlie';
UPDATE employees SET address = '789 Konishi St, Tokyo' WHERE first_name = 'David';
ALTER TABLE departments ADD COLUMN description TEXT;
UPDATE departments SET description = 'Core infrastructure and backend services' WHERE name = 'Engineering';
UPDATE departments SET description = 'Public relations and brand management' WHERE name = 'Marketing';
UPDATE departments SET description = 'Employee records and talent acquisition' WHERE name = 'Human Resources';
UPDATE departments SET description = 'Client sales and account management' WHERE name = 'Sales';
UPDATE departments SET description = 'Internal helpdesk and network maintenance' WHERE name = 'IT Support';
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_name = 'Architecture Design';
UPDATE project_tasks SET complexity_score = 3 WHERE task_name = 'Data Sync';
UPDATE project_tasks SET complexity_score = 2 WHERE task_name = 'Market Research';
UPDATE project_tasks SET complexity_score = 4 WHERE task_name = 'Regional Setup';
UPDATE project_tasks SET complexity_score = 1 WHERE task_name = 'Legal Review';
ALTER TABLE employees ADD COLUMN skills TEXT[];
UPDATE employees SET skills = ARRAY['Python', 'SQL', 'AWS'] WHERE first_name = 'Alice';
UPDATE employees SET skills = ARRAY['Java', 'Docker'] WHERE first_name = 'Bob';
UPDATE employees SET skills = ARRAY['Design', 'CSS'] WHERE first_name = 'Charlie';
UPDATE employees SET skills = ARRAY['Sales', 'Negotiation'] WHERE first_name = 'David';
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
UPDATE projects SET customer_name = 'Internal' WHERE title = 'Cloud Migration';
UPDATE projects SET customer_name = 'External Clients' WHERE title = 'Brand Overhaul';
UPDATE projects SET customer_name = 'APAC Partners' WHERE title = 'Global Expansion';
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
UPDATE project_assignments SET manager_approval = TRUE WHERE role_name = 'Lead Architect';
UPDATE project_assignments SET manager_approval = TRUE WHERE role_name = 'Project Lead';
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
UPDATE departments SET site_manager = 'John Doe' WHERE location = 'New York';
UPDATE departments SET site_manager = 'Jane Doe' WHERE location = 'London';
UPDATE departments SET site_manager = 'Hans Muller' WHERE location = 'Berlin';
UPDATE departments SET site_manager = 'Ken Sato' WHERE location = 'Tokyo';
UPDATE departments SET site_manager = 'Liam Murphy' WHERE location = 'Dublin'