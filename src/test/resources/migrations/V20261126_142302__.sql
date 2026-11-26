DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    manager_id INTEGER REFERENCES employees(id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE ROLE developer_role;
CREATE ROLE manager_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT developer_role TO alice_user;
GRANT manager_role TO bob_user;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON departments TO manager_role;
GRANT ALL PRIVILEGES ON employees TO manager_role;
GRANT ALL PRIVILEGES ON projects TO manager_role;
GRANT ALL PRIVILEGES ON project_members TO manager_role;
GRANT ALL PRIVILEGES ON project_tasks TO manager_role;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'New York');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 250000.00, 'London');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-15', 85000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2023-03-20', 75000, 'active');
INSERT INTO projects (title, description, start_date, end_date, budget, manager_id, is_active) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-12-31', 100000, 1, TRUE);
INSERT INTO projects (title, description, start_date, end_date, budget, manager_id, is_active) VALUES ('New Product Launch', 'Market research and branding', '2024-02-01', '2024-06-01', 50000, 2, TRUE);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Manager');
INSERT INTO project_tasks (project_id, task_name, priority, due_date, is_completed, details, estimated_hours) VALUES (1, 'Setup VPC', 1, '2024-02-15 17:00:00', FALSE, 'Define subnets and routing', 40);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, is_completed, details, estimated_hours) VALUES (2, 'Design Logo', 2, '2024-03-01 17:00:00', FALSE, 'Work with design agency', 20);
UPDATE departments SET budget = budget + 10000 WHERE code = 'ENG';
UPDATE employees SET salary = salary + 5000 WHERE status = 'active';
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SLS', 300000.00, 'Tokyo');
INSERT INTO departments (name, code, budget, location_city) VALUES ('HR', 'HRM', 150000.00, 'Berlin');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 3, '2023-05-10', 65000, 'active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Bob', 'White', 'bob.w@corp.com', 4, '2023-06-15', 60000, 'active');
INSERT INTO projects (title, description, start_date, end_date, budget, manager_id, is_active) VALUES ('Q3 Sales Drive', 'Increase regional sales', '2024-07-01', '2024-09-30', 75000, 3, TRUE);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (3, 3, 'Sales Lead');
INSERT INTO project_tasks (project_id, task_name, priority, due_date, is_completed, details, estimated_hours) VALUES (3, 'Campaign Setup', 1, '2024-07-15 17:00:00', FALSE, 'Social media ads', 60);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
UPDATE departments SET head_of_department = 1 WHERE code = 'ENG';
UPDATE departments SET head_of_department = 2 WHERE code = 'MKT';
UPDATE departments SET head_of_department = 3 WHERE code = 'SLS';
UPDATE departments SET head_of_department = 4 WHERE code = 'HRM';
INSERT INTO project_tasks (project_id, task_name, priority, due_date, is_completed, details, estimated_hours) VALUES (1, 'Data Migration', 1, '2024-10-01 17:00:00', FALSE, 'Move db records', 120);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, is_completed, details, estimated_hours) VALUES (2, 'Content Creation', 2, '2024-04-15 17:00:00', FALSE, 'Blog posts', 30);
INSERT INTO project_tasks (project_id, task_name, priority, due_date, is_completed, details, estimated_hours) VALUES (3, 'Lead Outreach', 1, '2024-08-01 17:00:00', FALSE, 'Call prospects', 80);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
UPDATE project_tasks SET status = 'in-progress' WHERE is_completed = FALSE;
UPDATE project_tasks SET status = 'completed' WHERE is_completed = TRUE;
ALTER TABLE employees ADD COLUMN department_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North America' WHERE location_city = 'New York';
UPDATE departments SET region = 'Europe' WHERE location_city IN ('London', 'Berlin');
UPDATE departments SET region = 'Asia' WHERE location_city = 'Tokyo';
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(id)