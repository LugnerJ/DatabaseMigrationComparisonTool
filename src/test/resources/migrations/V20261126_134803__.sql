DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name TEXT,
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 300000.00);

INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@example.com', 80000, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 95000, 1, '2019-05-20');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 70000, 2, '2021-03-10');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Bob', 'White', 'bob.white@example.com', 60000, 3, '2022-06-01');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Charlie', 'Green', 'charlie.green@example.com', 85000, 4, '2018-11-12');

INSERT INTO projects (title, description, start_date, end_date, budget_allocated) VALUES ('Database Migration', 'Migrate legacy data to PG16', '2023-01-01', '2023-12-31', 50000);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated) VALUES ('Web Redesign', 'Refresh front end assets', '2023-06-01', '2023-09-01', 30000);
INSERT INTO projects (title, description, start_date, end_date, budget_allocated) VALUES ('Cloud Infra', 'Move to AWS', '2024-01-01', '2024-06-01', 100000);

INSERT INTO tasks (project_id, assigned_to, task_name, priority, status) VALUES (1, 1, 'Setup Schema', 1, 'completed');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, status) VALUES (1, 2, 'Data Extraction', 2, 'in-progress');
INSERT INTO tasks (project_id, assigned_to, task_name, priority, status) VALUES (2, 3, 'Design UI', 1, 'pending');

INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (2, 1, 'Developer', 150);
INSERT INTO project_assignments (employee_id, project_id, role_name, hours_allocated) VALUES (3, 2, 'Designer', 80);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;

ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'active';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;

ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension TEXT;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN cost_center TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE departments ADD COLUMN primary_system_id TEXT;

UPDATE employees SET middle_name = 'Middle' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET city = 'New York' WHERE employee_id = 1;
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET complexity_score = 10 WHERE project_id = 1;
UPDATE departments SET region = 'North America' WHERE department_id = 1;
UPDATE departments SET is_remote_friendly = TRUE WHERE department_id = 1;

COMMIT;