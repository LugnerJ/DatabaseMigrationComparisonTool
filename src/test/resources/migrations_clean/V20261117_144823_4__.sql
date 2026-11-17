DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building D', 800000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'j.smith@company.com', '2019-05-20', 92000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'a.brown@company.com', '2021-03-10', 65000.00, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'White', 'b.white@company.com', '2018-11-22', 72000.00, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Green', 'c.green@company.com', '2022-01-05', 78000.00, 1);

INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', 1, 'in-progress');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Cloud Infrastructure', '2023-06-01', 2, 'planned');
INSERT INTO projects (title, start_date, manager_id, status) VALUES ('Marketing Campaign', '2023-08-15', 4, 'active');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 5, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Manager');

INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Setup PG 16', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Migrate Schemas', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Verify Data', 2, '2023-04-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (2, 'Setup AWS', 1, '2023-07-01');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (3, 'Create Ads', 2, '2023-09-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);