DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_role VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INT,
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    task_id INT REFERENCES project_tasks(id),
    role_description TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 250000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_role) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, job_role) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Backend Dev');
INSERT INTO projects (title, description, priority, status) VALUES ('Database Migration', 'Migrate production DB', 1, 'In Progress');
INSERT INTO projects (title, description, priority, status) VALUES ('Security Audit', 'Review internal policies', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Schema Design', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Backup Preparation', 10);
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (2, 2, 'Data Analyst');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INT;
ALTER TABLE employees RENAME COLUMN job_role TO staff_role;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE departments RENAME COLUMN name TO department_name;
INSERT INTO departments (department_name, budget, office_location) VALUES ('HR', 100000.00, 'Building A');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Marketing', 150000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, staff_role) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000, 'Sales Rep');
INSERT INTO employees (department_id, first_name, last_name, email, salary, staff_role) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 75000, 'HR Manager');
INSERT INTO projects (title, details, priority, status, progress_percentage) VALUES ('Q4 Marketing Campaign', 'End of year push', 3, 'Not Started', 0);
INSERT INTO projects (title, details, priority, status, progress_percentage) VALUES ('Employee Onboarding Revamp', 'Improve hiring pipeline', 2, 'In Progress', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level) VALUES (3, 'Ad Spend Analysis', 15, 'High');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level) VALUES (4, 'Documentation Update', 8, 'Medium');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (3, 3, 'Campaign Coordinator');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (4, 4, 'HR Specialist');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Support', 80000.00, 'Building C');
INSERT INTO employees (department_id, first_name, last_name, email, salary, staff_role) VALUES (4, 'Eve', 'Adams', 'eve@company.com', 60000, 'Support Tech');
INSERT INTO projects (title, details, priority, status, progress_percentage) VALUES ('Ticket System Upgrade', 'Better tracking', 1, 'In Progress', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level) VALUES (5, 'User Feedback Collection', 5, 'High');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (5, 5, 'Support Analyst');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Legal', 120000.00, 'Building A');
INSERT INTO employees (department_id, first_name, last_name, email, salary, staff_role) VALUES (5, 'Frank', 'Castle', 'frank@company.com', 110000, 'General Counsel');
INSERT INTO projects (title, details, priority, status, progress_percentage) VALUES ('Compliance Review', 'GDPR checks', 1, 'Not Started', 0);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level) VALUES (6, 'Documentation Review', 40, 'Critical');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (6, 6, 'Legal Lead');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Logistics', 90000.00, 'Building D');
INSERT INTO employees (department_id, first_name, last_name, email, salary, staff_role) VALUES (6, 'Grace', 'Hopper', 'grace@company.com', 95000, 'Logistics Manager');
INSERT INTO projects (title, details, priority, status, progress_percentage) VALUES ('Supply Chain Optimization', 'Reduce overhead', 2, 'In Progress', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level) VALUES (7, 'Data Mapping', 25, 'High');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (7, 7, 'Analyst');
INSERT INTO departments (department_name, budget, office_location) VALUES ('Research', 200000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, staff_role) VALUES (7, 'Hank', 'Pym', 'hank@company.com', 120000, 'Lead Researcher');
INSERT INTO projects (title, details, priority, status, progress_percentage) VALUES ('New Product Discovery', 'R&D initiatives', 1, 'In Progress', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, priority_level) VALUES (8, 'Prototype Testing', 50, 'Critical');
INSERT INTO project_assignments (employee_id, task_id, role_description) VALUES (8, 8, 'Senior Scientist');