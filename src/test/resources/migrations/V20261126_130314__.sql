DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    years_of_experience INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_cap NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(50),
    assignment_date DATE DEFAULT CURRENT_DATE,
    hours_per_week INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    priority_order INTEGER,
    task_category VARCHAR(30)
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

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (5, 'Support', 'Building E', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 1, 'Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 80000, 1, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 75000, 2, 'Analyst');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (4, 'Diana', 'Prince', 'diana@company.com', 90000, 4, 'Sales Rep');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id, job_title) VALUES (5, 'Edward', 'Norton', 'ed@company.com', 60000, 5, 'Support Tech');

INSERT INTO projects (project_id, project_name, start_date, budget_cap, manager_id, department_id, status) VALUES (101, 'Migration V1', '2023-01-01', 50000.00, 1, 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, budget_cap, manager_id, department_id, status) VALUES (102, 'Brand Refresh', '2023-02-01', 25000.00, 3, 2, 'Planning');
INSERT INTO projects (project_id, project_name, start_date, budget_cap, manager_id, department_id, status) VALUES (103, 'Global Expansion', '2023-03-01', 100000.00, 4, 4, 'Active');

INSERT INTO project_members (member_id, project_id, employee_id, role_in_project, hours_per_week) VALUES (1, 101, 1, 'Lead', 40);
INSERT INTO project_members (member_id, project_id, employee_id, role_in_project, hours_per_week) VALUES (2, 101, 2, 'Developer', 40);
INSERT INTO project_members (member_id, project_id, employee_id, role_in_project, hours_per_week) VALUES (3, 102, 3, 'Analyst', 20);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (1, 101, 2, 'Configure Database', 10, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (2, 101, 2, 'Run Migrations', 5, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (3, 102, 3, 'Design Logo', 20, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (4, 103, 4, 'Market Research', 15, 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (5, 103, 4, 'Client Outreach', 25, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (6, 103, 4, 'Strategy Meeting', 5, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (7, 101, 1, 'Review Code', 5, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (8, 102, 3, 'Update Guidelines', 10, 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (9, 102, 3, 'Stakeholder Demo', 2, 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, estimated_hours, priority_order) VALUES (10, 103, 4, 'Final Report', 8, 4);

ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_account_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;

UPDATE projects SET progress_percentage = 10 WHERE project_id = 101;
UPDATE projects SET progress_percentage = 5 WHERE project_id = 102;
UPDATE projects SET progress_percentage = 20 WHERE project_id = 103;
UPDATE employees SET clearance_level = 5 WHERE employee_id = 1;
UPDATE employees SET clearance_level = 3 WHERE employee_id = 2;
UPDATE employees SET clearance_level = 2 WHERE employee_id = 3;
UPDATE employees SET clearance_level = 3 WHERE employee_id = 4;
UPDATE employees SET clearance_level = 1 WHERE employee_id = 5;
UPDATE departments SET region = 'North' WHERE department_id = 1;
UPDATE departments SET region = 'South' WHERE department_id = 2;
UPDATE departments SET region = 'East' WHERE department_id = 3;
UPDATE departments SET region = 'West' WHERE department_id = 4;
UPDATE departments SET region = 'Central' WHERE department_id = 5;
UPDATE project_tasks SET difficulty_rating = 5 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_rating = 3 WHERE task_id = 2;
UPDATE project_tasks SET difficulty_rating = 4 WHERE task_id = 3;
UPDATE project_tasks SET difficulty_rating = 2 WHERE task_id = 4;
UPDATE project_tasks SET difficulty_rating = 4 WHERE task_id = 5;
UPDATE project_tasks SET difficulty_rating = 1 WHERE task_id = 6;
UPDATE project_tasks SET difficulty_rating = 3 WHERE task_id = 7;
UPDATE project_tasks SET difficulty_rating = 2 WHERE task_id = 8;
UPDATE project_tasks SET difficulty_rating = 1 WHERE task_id = 9;
UPDATE project_tasks SET difficulty_rating = 3 WHERE task_id = 10;