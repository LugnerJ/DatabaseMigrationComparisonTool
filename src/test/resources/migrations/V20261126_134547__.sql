DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(200)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    contact_number VARCHAR(20)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(100) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    quantity INTEGER DEFAULT 0,
    unit_cost NUMERIC(12, 2),
    purchase_date DATE,
    maintenance_interval_days INTEGER
);
CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level VARCHAR(20)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    title VARCHAR(100),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES project_details(project_id),
    task_name VARCHAR(200),
    assigned_date DATE,
    due_date DATE,
    priority INTEGER,
    hours_estimated INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage NUMERIC(5, 2)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG'), ('Marketing', 'MKT'), ('Human Resources', 'HR'), ('Operations', 'OPS'), ('Finance', 'FIN'), ('Legal', 'LEG'), ('IT Support', 'ITS'), ('R&D', 'RND'), ('Sales', 'SLS'), ('Product', 'PRD');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1), ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 92000.00, 1), ('Alice', 'Johnson', 'alice.j@corp.com', '2021-06-10', 75000.00, 2), ('Bob', 'Brown', 'bob.b@corp.com', '2018-11-05', 68000.00, 3), ('Charlie', 'Davis', 'charlie.d@corp.com', '2022-02-12', 72000.00, 4), ('David', 'Wilson', 'david.w@corp.com', '2020-09-30', 88000.00, 5), ('Eve', 'Miller', 'eve.m@corp.com', '2021-04-18', 95000.00, 8), ('Frank', 'Moore', 'frank.m@corp.com', '2019-12-01', 70000.00, 7), ('Grace', 'Taylor', 'grace.t@corp.com', '2023-01-20', 65000.00, 9), ('Henry', 'Anderson', 'henry.a@corp.com', '2020-08-15', 78000.00, 10);
INSERT INTO project_details (project_name, start_date, end_date, budget, manager_id, priority_level) VALUES ('Alpha Optimization', '2023-01-01', '2023-12-31', 500000.00, 1, 'High'), ('Beta Launch', '2023-03-01', '2023-09-01', 250000.00, 2, 'Medium'), ('Gamma Research', '2023-05-01', '2024-05-01', 750000.00, 7, 'High'), ('Delta Cleanup', '2023-06-01', '2023-12-01', 100000.00, 5, 'Low'), ('Epsilon Migration', '2023-07-01', '2024-07-01', 300000.00, 10, 'Medium');
INSERT INTO project_milestones (project_id, title, due_date, description) VALUES (1, 'Initial Analysis', '2023-02-01', 'Detailed analysis of existing systems'), (1, 'Prototype Development', '2023-05-01', 'Building the core components'), (2, 'Marketing Plan', '2023-04-01', 'Drafting the go-to-market strategy'), (3, 'Data Gathering', '2023-08-01', 'Collecting raw research data'), (5, 'Cloud Setup', '2023-09-01', 'Setting up infrastructure');
INSERT INTO employee_tasks (emp_id, project_id, task_name, assigned_date, due_date, priority, hours_estimated) VALUES (1, 1, 'Refactor Legacy Code', '2023-01-05', '2023-03-05', 1, 120), (2, 1, 'Implement New API', '2023-01-10', '2023-04-10', 1, 150), (3, 2, 'Design Social Campaign', '2023-03-05', '2023-04-05', 2, 80), (7, 3, 'Perform Literature Review', '2023-05-15', '2023-07-15', 1, 200), (10, 5, 'Configure Servers', '2023-07-10', '2023-08-10', 2, 60);
INSERT INTO project_assignments (project_id, emp_id, role_description, is_lead, allocation_percentage) VALUES (1, 1, 'Lead Backend Engineer', TRUE, 100.00), (1, 2, 'Full Stack Developer', FALSE, 50.00), (2, 3, 'Marketing Strategist', TRUE, 100.00), (3, 7, 'Lead Researcher', TRUE, 100.00), (5, 10, 'Cloud Architect', TRUE, 100.00);
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE project_details SET budget = budget * 1.10 WHERE priority_level = 'High';
UPDATE department_resources SET quantity = quantity + 10 WHERE resource_name LIKE 'Laptop%';
UPDATE project_milestones SET completed = TRUE WHERE due_date < CURRENT_DATE;
UPDATE employee_tasks SET priority = 3 WHERE due_date > '2024-01-01';
UPDATE project_assignments SET allocation_percentage = 75.00 WHERE is_lead = FALSE;
UPDATE departments SET office_location = 'Building A' WHERE dept_name = 'Engineering';
UPDATE departments SET office_location = 'Building B' WHERE dept_name = 'Marketing';
UPDATE departments SET office_location = 'Building C' WHERE dept_name = 'HR';
UPDATE departments SET office_location = 'Building D' WHERE dept_name = 'Operations';
UPDATE employees SET status = 'Active' WHERE hire_date < '2023-01-01';
UPDATE employees SET status = 'Probation' WHERE hire_date >= '2023-01-01';
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_details ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_details ADD COLUMN project_status VARCHAR(20);
ALTER TABLE project_details ADD COLUMN last_audit_date DATE;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_milestones ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN sub_tasks_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blockers TEXT;
ALTER TABLE employee_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;