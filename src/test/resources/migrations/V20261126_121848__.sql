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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Product', 'Building A', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 90000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 95000, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 75000, '2021-06-01');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'White', 'bob.white@company.com', 3, 65000, '2022-09-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Black', 'charlie.black@company.com', 5, 85000, '2020-11-12');

INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Mobile App', 'Develop iOS app', '2023-02-01', 'Planning', 2);
INSERT INTO projects (name, description, start_date, status, manager_id) VALUES ('Website Redesign', 'Update UI/UX', '2023-03-01', 'In Progress', 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Designer');

INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date, details) VALUES (1, 'Setup VPC', 1, 1, '2023-04-01', 'Configure virtual private cloud');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date, details) VALUES (1, 'Database Migr', 2, 2, '2023-04-15', 'Perform data migration');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date, details) VALUES (2, 'Design Mockups', 3, 1, '2023-05-01', 'Create Figma files');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date, details) VALUES (3, 'Homepage Layout', 3, 2, '2023-05-15', 'Design index.html');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, due_date, details) VALUES (3, 'Footer Links', 5, 3, '2023-06-01', 'Fix navigation links');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN hours_worked NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);