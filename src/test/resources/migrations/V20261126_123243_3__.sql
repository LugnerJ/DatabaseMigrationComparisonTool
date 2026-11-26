DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date DATE,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT developer_role TO developer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Paris', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 98000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 85000, 'On Leave');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, 75000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Black', 'charlie.black@corp.com', 4, 110000, 'Active');

INSERT INTO projects (title, description, department_id) VALUES ('Cloud Migration', 'Moving internal servers to AWS', 1);
INSERT INTO projects (title, description, department_id) VALUES ('Employee Portal', 'New HR management tool', 2);
INSERT INTO projects (title, description, department_id) VALUES ('Brand Refresh', 'Update marketing assets', 3);
INSERT INTO projects (title, description, department_id) VALUES ('Q4 Audit', 'Yearly financial audit', 4);
INSERT INTO projects (title, description, department_id) VALUES ('Automation', 'Warehouse robotic integration', 5);

INSERT INTO tasks (project_id, title, priority, assigned_employee_id) VALUES (1, 'Initialize Terraform', 1, 1);
INSERT INTO tasks (project_id, title, priority, assigned_employee_id) VALUES (1, 'Config DB', 2, 2);
INSERT INTO tasks (project_id, title, priority, assigned_employee_id) VALUES (2, 'Design DB', 1, 3);
INSERT INTO tasks (project_id, title, priority, assigned_employee_id) VALUES (3, 'Create Logos', 3, 4);
INSERT INTO tasks (project_id, title, priority, assigned_employee_id) VALUES (4, 'Verify Ledgers', 1, 5);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started terraform setup', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for credentials', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Database schema finalized', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Colors selected', 4);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Auditing started', 5);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'DBA');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'HR Specialist');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 5, 'Accountant');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT 'N/A';
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_estimate SET DEFAULT 0.00;

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE departments RENAME COLUMN location TO building_site;