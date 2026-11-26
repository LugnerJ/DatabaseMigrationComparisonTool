DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS project_manager;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INT,
    notes TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    description TEXT,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    complexity_level INT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT, UPDATE ON departments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@example.com', 88000, '2021-03-22');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status) VALUES (1, 'Alpha Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO project_members (project_id, employee_id, role, joined_at) VALUES (1, 1, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Design', 1, '2023-06-01', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Migration', 2, '2023-07-01', 30);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Testing', 1, '2023-08-01', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Product', 450000.00, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Denver');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 120000.00, 'Washington');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Phoenix');
INSERT INTO departments (name, budget, location) VALUES ('IT', 600000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('R&D', 800000.00, 'San Diego');
INSERT INTO departments (name, budget, location) VALUES ('Customer Success', 250000.00, 'Miami');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', 75000, '2022-05-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'David', 'Wilson', 'david@example.com', 82000, '2022-06-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Eve', 'Davis', 'eve@example.com', 68000, '2022-07-20');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (5, 'Frank', 'Miller', 'frank@example.com', 92000, '2022-08-25');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (6, 'Grace', 'Moore', 'grace@example.com', 105000, '2022-09-30');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (7, 'Hank', 'Taylor', 'hank@example.com', 85000, '2022-10-05');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (8, 'Ivy', 'Anderson', 'ivy@example.com', 98000, '2022-11-12');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (9, 'Jack', 'Thomas', 'jack@example.com', 120000, '2022-12-18');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (10, 'Karen', 'Jackson', 'karen@example.com', 72000, '2023-01-22');

INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (2, 'Ad Campaign', '2023-02-01', '2023-06-01', 2, 'Planned', 'Social media outreach');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (3, 'Mobile App v2', '2023-03-01', '2023-09-01', 1, 'Active', 'UI overhaul');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (4, 'Training Manuals', '2023-04-01', '2023-05-01', 3, 'Drafting', 'Internal documentation');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (5, 'Q3 Audit', '2023-05-01', '2023-07-01', 1, 'Scheduled', 'Compliance check');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (6, 'Contract Review', '2023-06-01', '2023-08-01', 2, 'Ongoing', 'Vendor agreements');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (7, 'Process Automation', '2023-07-01', '2023-12-01', 2, 'Active', 'Workflow efficiency');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (8, 'Server Upgrade', '2023-08-01', '2023-10-01', 1, 'Planned', 'Hardware replacement');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (9, 'AI Research', '2023-09-01', '2024-09-01', 1, 'Research', 'Machine learning models');
INSERT INTO projects (department_id, name, start_date, end_date, priority, status, description) VALUES (10, 'Customer Portal', '2023-10-01', '2024-01-01', 2, 'Planning', 'Feedback loop');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Target Audience Analysis', 3, '2023-03-15', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'Wireframe Mockups', 4, '2023-04-01', 50);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (4, 'Draft HR Policy', 5, '2023-04-20', 15);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (5, 'Financial Records Review', 6, '2023-06-15', 80);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (6, 'Review Service Level Agreement', 7, '2023-07-10', 25);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (7, 'Logistics Pipeline', 8, '2023-08-15', 60);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (8, 'Inventory Audit', 9, '2023-09-01', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (9, 'Data Ingestion Test', 10, '2023-10-01', 100);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (10, 'User Interface Prototype', 11, '2023-11-01', 35);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Documentation Review', 1, '2023-11-15', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (2, 'Budget Approval', 3, '2023-03-20', 5);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (3, 'User Feedback Collection', 4, '2023-05-01', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (4, 'Manual Distribution', 5, '2023-05-15', 10);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (5, 'Internal Audit Report', 6, '2023-07-05', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (6, 'Vendor Communication', 7, '2023-07-20', 15);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (7, 'System Deployment', 8, '2023-11-01', 50);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (8, 'Hardware Procurement', 9, '2023-09-15', 20);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (9, 'Neural Network Training', 10, '2024-01-01', 200);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (10, 'Survey Implementation', 11, '2023-12-01', 30);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Final Performance Review', 2, '2023-12-20', 15);