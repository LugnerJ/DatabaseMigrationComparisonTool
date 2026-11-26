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
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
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
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-02-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-05-20', 70000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-03-01', 90000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Edward', 'Norton', 'edward@company.com', '2023-07-12', 65000, 3);

INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate all servers to AWS', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Social Media Campaign', 'Launch new brand identity', '2024-02-01', '2024-06-30', 3, 'Planned');
INSERT INTO projects (title, description, start_date, end_date, manager_id, status) VALUES ('Global Sales Expansion', 'Increase sales in EU', '2024-03-01', '2025-03-01', 4, 'Active');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completed) VALUES (1, 'Inventory Analysis', 1, '2024-02-01', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completed) VALUES (1, 'Network Setup', 2, '2024-02-15', 2, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completed) VALUES (2, 'Design Review', 3, '2024-03-01', 1, FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, priority, completed) VALUES (3, 'Region Research', 4, '2024-04-01', 3, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);