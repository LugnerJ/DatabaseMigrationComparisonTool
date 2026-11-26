DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (department_name, office_location, budget, description) VALUES ('IT', 'Building A', 500000.00, 'Information Technology Department');
INSERT INTO departments (department_name, office_location, budget, description) VALUES ('HR', 'Building B', 100000.00, 'Human Resources Department');
INSERT INTO departments (department_name, office_location, budget, description) VALUES ('Finance', 'Building C', 250000.00, 'Finance and Accounting');
INSERT INTO departments (department_name, office_location, budget, description) VALUES ('Operations', 'Building D', 300000.00, 'Operational Excellence');
INSERT INTO departments (department_name, office_location, budget, description) VALUES ('Sales', 'Building E', 400000.00, 'Sales and Marketing');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-10', 1, 85000, '555-0101');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 1, 92000, '555-0102');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-08-20', 2, 75000, '555-0103');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-03-01', 3, 95000, '555-0104');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, phone_number) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', '2023-01-10', 4, 60000, '555-0105');

INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level, status, total_budget) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1, 'Active', 150000.00);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level, status, total_budget) VALUES ('Employee Portal', '2024-02-01', '2024-06-01', 1, 2, 'Planning', 50000.00);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level, status, total_budget) VALUES ('Budget Review', '2024-03-01', '2024-04-01', 3, 3, 'In Progress', 10000.00);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level, status, total_budget) VALUES ('Sales Outreach', '2024-01-15', '2024-11-01', 5, 2, 'Active', 75000.00);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level, status, total_budget) VALUES ('Training Program', '2024-05-01', '2024-08-01', 2, 4, 'Planning', 20000.00);

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Initial Analysis', '2024-02-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Data Migration', '2024-06-01', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (2, 'Design Approval', '2024-03-01', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (3, 'Report Finalization', '2024-03-25', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (4, 'Client Outreach', '2024-04-01', FALSE);

INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (2, 1, 'Cloud Engineer', 160);
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (3, 5, 'HR Coordinator', 80);
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (4, 3, 'Financial Analyst', 120);
INSERT INTO employee_assignments (employee_id, project_id, role_description, hours_allocated) VALUES (5, 4, 'Sales Associate', 100);

INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Refactor Legacy Code', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (1, 'Configure AWS', 2, 'Not Started');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (2, 'Database Schema', 1, 'Pending');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (3, 'Verify Budget Sheets', 4, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, assigned_to, status) VALUES (4, 'Update Client List', 5, 'Not Started');