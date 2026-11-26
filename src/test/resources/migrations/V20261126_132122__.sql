DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_budgets;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_budgets (
    budget_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    allocated_amount NUMERIC(15, 2),
    fiscal_year INTEGER,
    approved_by VARCHAR(100)
);

CREATE TABLE employee_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description TEXT,
    hours_per_week INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    priority INTEGER DEFAULT 1,
    assigned_emp_id INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 85000.00, '2020-01-15');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 92000.00, '2019-03-22');

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 101, 'active');
INSERT INTO projects VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 102, 'active');

INSERT INTO project_budgets VALUES (1, 1, 50000.00, 2023, 'Executive Board');
INSERT INTO project_budgets VALUES (2, 2, 75000.00, 2023, 'Executive Board');

INSERT INTO employee_assignments VALUES (1, 101, 1, 'Lead Dev', 40);
INSERT INTO employee_assignments VALUES (2, 102, 2, 'Project Lead', 40);

INSERT INTO project_tasks VALUES (1, 1, 'Setup Repo', 1, 101, TRUE, 'Done');
INSERT INTO project_tasks VALUES (2, 2, 'Market Research', 2, 102, FALSE, 'Ongoing');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_budgets TO project_manager_user;

COMMIT;