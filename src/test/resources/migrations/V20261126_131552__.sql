DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    hours_estimated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT, UPDATE(status) ON tasks TO employee_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Paris');

INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 80000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 60000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (3, 'David', 'Miller', 'david@company.com', 70000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, salary, status) VALUES (4, 'Eve', 'Davis', 'eve@company.com', 55000, 'Active');

INSERT INTO projects (department_id, title, description, start_date, priority, is_active) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 1, TRUE);
INSERT INTO projects (department_id, title, description, start_date, priority, is_active) VALUES (2, 'Q1 Campaign', 'Launch new social media ads', '2023-02-01', 2, TRUE);
INSERT INTO projects (department_id, title, description, start_date, priority, is_active) VALUES (3, 'Global Sales', 'Expand sales reach', '2023-03-01', 3, TRUE);

INSERT INTO tasks (project_id, assigned_to, title, due_date, hours_estimated, status) VALUES (1, 1, 'Setup VPC', '2023-01-15', 20, 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, due_date, hours_estimated, status) VALUES (1, 2, 'Deploy App', '2023-02-01', 40, 'Pending');
INSERT INTO tasks (project_id, assigned_to, title, due_date, hours_estimated, status) VALUES (2, 3, 'Create Ads', '2023-02-15', 30, 'Pending');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Marketing Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;

ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

ALTER TABLE departments ADD COLUMN internal_reference_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);

ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;

ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hours_allocated_weekly INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;

UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE status = 'Active' AND department_id = 1;
UPDATE projects SET is_active = FALSE WHERE end_date < CURRENT_DATE;
UPDATE tasks SET status = 'Completed' WHERE due_date < '2023-01-20' AND status = 'Pending';
UPDATE project_assignments SET approval_status = 'Approved' WHERE role = 'Lead Engineer';

INSERT INTO departments (name, budget, location) SELECT 'Research', 1000000.00, 'Boston' WHERE NOT EXISTS (SELECT 1 FROM departments WHERE name = 'Research');
INSERT INTO departments (name, budget, location) SELECT 'Design', 200000.00, 'Seattle' WHERE NOT EXISTS (SELECT 1 FROM departments WHERE name = 'Design');
INSERT INTO departments (name, budget, location) SELECT 'QA', 180000.00, 'Austin' WHERE NOT EXISTS (SELECT 1 FROM departments WHERE name = 'QA');
INSERT INTO departments (name, budget, location) SELECT 'Legal', 350000.00, 'DC' WHERE NOT EXISTS (SELECT 1 FROM departments WHERE name = 'Legal');
INSERT INTO departments (name, budget, location) SELECT 'Finance', 400000.00, 'New York' WHERE NOT EXISTS (SELECT 1 FROM departments WHERE name = 'Finance');