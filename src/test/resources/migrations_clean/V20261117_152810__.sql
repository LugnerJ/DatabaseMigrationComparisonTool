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
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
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
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 2, 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 1, 85000, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-09-01', 3, 65000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES ('Edward', 'Norton', 'ed@company.com', '2018-11-12', 4, 110000, 'Financial Analyst');

INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Cloud Migration', 'Migrate all services to AWS', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Brand Refresh', 'Update corporate identity', '2023-02-01', '2023-08-30', 2);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Employee Portal', 'New HR internal website', '2023-03-01', '2023-10-15', 3);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Budget Automation', 'Automate monthly reporting', '2023-04-01', '2023-09-30', 4);
INSERT INTO projects (title, description, start_date, end_date, department_id) VALUES ('Warehouse Logistics', 'Improve inventory tracking', '2023-05-01', '2023-11-20', 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Support');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 5, 'Lead');

INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'Setup VPC', 1, '2023-02-01', 1);
INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (1, 'Database Migration', 2, '2023-03-15', 3);
INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (2, 'Design new logo', 1, '2023-04-01', 2);
INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (3, 'Create signup form', 2, '2023-05-20', 4);
INSERT INTO project_tasks (project_id, title, priority, due_date, assigned_to) VALUES (4, 'Integrate Excel API', 1, '2023-06-15', 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN description_long TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);

ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);

ALTER TABLE project_members ADD COLUMN hours_per_week NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN secondary_role VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notes TEXT;

INSERT INTO departments (name, budget, office_location, business_unit) VALUES ('Research', 1000000.00, 'Building B', 'R&D');
INSERT INTO departments (name, budget, office_location, business_unit) VALUES ('IT', 2000000.00, 'Building A', 'Infrastructure');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Frank', 'Castle', 'frank@company.com', 99000, 'Security');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Grace', 'Hopper', 'grace@company.com', 150000, 'Systems Architect');
INSERT INTO projects (title, description, start_date, internal_code) VALUES ('Quantum Computing', 'Research on qubit stability', '2024-01-01', 'QC-2024');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (6, 'Theory validation', 1, 160.00);
INSERT INTO project_members (project_id, employee_id, role, hours_per_week) VALUES (6, 6, 'Lead', 40.00);