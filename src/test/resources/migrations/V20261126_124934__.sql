DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 3000000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 4000000, 'Building E');
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 110000);
INSERT INTO projects (title, status, priority, description) VALUES ('Cloud Migration', 'In Progress', 1, 'Migrate servers to AWS');
INSERT INTO projects (title, status, priority, description) VALUES ('Employee Portal', 'Planning', 2, 'New web interface for HR');
INSERT INTO projects (title, status, priority, description) VALUES ('Q3 Marketing', 'Active', 3, 'Campaign for new product');
INSERT INTO projects (title, status, priority, description) VALUES ('Audit 2024', 'On Hold', 1, 'Annual financial audit');
INSERT INTO projects (title, status, priority, description) VALUES ('Office Renovation', 'Completed', 5, 'Update building A interiors');
INSERT INTO project_tasks (project_id, task_name, hours_estimated) VALUES (1, 'Initial Backup', 20);
INSERT INTO project_tasks (project_id, task_name, hours_estimated) VALUES (1, 'VPC Setup', 40);
INSERT INTO project_tasks (project_id, task_name, hours_estimated) VALUES (2, 'Design Mockups', 60);
INSERT INTO project_tasks (project_id, task_name, hours_estimated) VALUES (3, 'Ad Copy', 15);
INSERT INTO project_tasks (project_id, task_name, hours_estimated) VALUES (4, 'Statement Collection', 100);
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'FIN-01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'OPS-01' WHERE name = 'Operations';
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE project_tasks ALTER COLUMN hours_estimated TYPE NUMERIC(10, 2);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Main Office';
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (3, 4, 'Analyst');
INSERT INTO project_members (project_id, emp_id, role) VALUES (4, 5, 'Auditor');