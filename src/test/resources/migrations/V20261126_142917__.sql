DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    hours_allocated INTEGER,
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Berlin', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Tokyo', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Research', 'Paris', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-10', 65000.00, 'Marketing Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 1, '2022-07-22', 72000.00, 'Junior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 5, '2019-11-05', 95000.00, 'Researcher');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (5, 'Edward', 'Norton', 'edward@company.com', 4, '2023-01-12', 55000.00, 'Sales Rep');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (1, 'Cloud Migration', '2023-02-01', '2023-12-31', 1, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (2, 'Brand Refresh', '2023-04-01', '2023-09-30', 2, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (3, 'AI Research', '2023-06-01', '2024-06-01', 4, 'planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (4, 'Database Optimization', '2023-08-01', '2023-10-31', 1, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (5, 'Market Expansion', '2023-09-01', '2024-03-31', 5, 'planned');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (1, 1, 'Data Backup', 1, '2023-03-01 17:00:00', 1, 'Full database backup');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (2, 1, 'Server Setup', 3, '2023-03-15 17:00:00', 2, 'Configure cloud instances');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (3, 2, 'Logo Design', 2, '2023-04-15 17:00:00', 1, 'Create new brand logo');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (4, 3, 'Model Training', 4, '2023-12-01 17:00:00', 1, 'Train LLM models');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (5, 4, 'Query Refactoring', 1, '2023-09-01 17:00:00', 2, 'Optimize slow queries');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (1, 1, 1, 'Lead', 160, '2023-02-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (2, 1, 3, 'Support', 80, '2023-02-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (3, 2, 2, 'Lead', 120, '2023-04-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (4, 3, 4, 'Lead', 200, '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (5, 4, 1, 'Lead', 40, '2023-08-01');

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role SET DEFAULT 'member';

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Legal', 'Dublin', 50000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (7, 'Support', 'Sydney', 80000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (8, 'Logistics', 'Toronto', 120000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (9, 'Production', 'Seoul', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Executive', 'New York', 1000000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (6, 'Frank', 'Castle', 'frank@company.com', 6, '2023-02-01', 90000.00, 'Legal Counsel');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (7, 'Grace', 'Hopper', 'grace@company.com', 7, '2023-03-01', 75000.00, 'Support Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (8, 'Hank', 'Pym', 'hank@company.com', 8, '2023-04-01', 82000.00, 'Logistics Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (9, 'Ivy', 'Pepper', 'ivy@company.com', 9, '2023-05-01', 78000.00, 'Production Specialist');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (10, 'Jack', 'Frost', 'jack@company.com', 10, '2023-06-01', 150000.00, 'CEO');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (6, 'Compliance Audit', '2023-10-01', '2023-12-31', 6, 'active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (7, 'Support Automation', '2023-11-01', '2024-02-28', 7, 'planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (8, 'Supply Chain Review', '2023-12-01', '2024-05-31', 8, 'planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (9, 'Quality Control', '2024-01-01', '2024-06-30', 9, 'planned');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (10, 'Annual Strategy', '2024-01-01', '2024-03-01', 10, 'planned');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (6, 6, 'Policy Update', 6, '2023-11-15 17:00:00', 1, 'Review company policies');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (7, 7, 'Bot Implementation', 7, '2024-01-15 17:00:00', 2, 'Deploy chatbot');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (8, 8, 'Vendor Review', 8, '2024-02-01 17:00:00', 3, 'Audit vendors');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (9, 9, 'Factory Inspection', 9, '2024-03-01 17:00:00', 2, 'Visit production site');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, deadline, priority, description) VALUES (10, 10, 'Board Presentation', 10, '2024-02-15 17:00:00', 1, 'Prepare CEO speech');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (6, 6, 6, 'Lead', 100, '2023-10-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (7, 7, 7, 'Lead', 150, '2023-11-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (8, 8, 8, 'Lead', 200, '2023-12-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (9, 9, 9, 'Lead', 180, '2024-01-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, hours_allocated, assigned_date) VALUES (10, 10, 10, 'Lead', 50, '2024-01-01');