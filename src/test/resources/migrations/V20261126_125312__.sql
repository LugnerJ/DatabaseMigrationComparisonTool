DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS system_auditor_user;

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES locations(location_id),
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON employees TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO system_auditor_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_room_number INT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_allocated INT;
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES employees(employee_id);

ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN remote_work_policy TEXT;
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INT REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT FALSE;

INSERT INTO locations (name, address) VALUES ('Headquarters', '123 Main St');
INSERT INTO departments (name, location_id, budget) VALUES ('Engineering', 1, 500000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 90000);
INSERT INTO projects (title, department_id, priority) VALUES ('Cloud Migration', 1, 1);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Analysis', 'In Progress');

INSERT INTO locations (name, address) VALUES ('Branch Office', '456 Oak St');
INSERT INTO departments (name, location_id, budget) VALUES ('HR', 2, 100000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2021-06-15', 75000);
INSERT INTO projects (title, department_id, priority) VALUES ('HR Portal Upgrade', 2, 2);
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Design Phase', 'Pending');

INSERT INTO locations (name, address) VALUES ('Warehouse', '789 Industrial Rd');
INSERT INTO departments (name, location_id, budget) VALUES ('Operations', 3, 300000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 3, '2019-11-20', 65000);
INSERT INTO projects (title, department_id, priority) VALUES ('Inventory System', 3, 3);
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Hardware Setup', 'Completed');

INSERT INTO locations (name, address) VALUES ('Service Hub', '101 Service Ln');
INSERT INTO departments (name, location_id, budget) VALUES ('Support', 4, 150000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 4, '2022-03-10', 55000);
INSERT INTO projects (title, department_id, priority) VALUES ('Ticket Tracking', 4, 4);
INSERT INTO project_tasks (project_id, title, status) VALUES (4, 'Training', 'Pending');

INSERT INTO locations (name, address) VALUES ('Marketing Annex', '202 Market Blvd');
INSERT INTO departments (name, location_id, budget) VALUES ('Marketing', 5, 200000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 5, '2023-01-05', 70000);
INSERT INTO projects (title, department_id, priority) VALUES ('Brand Refresh', 5, 1);
INSERT INTO project_tasks (project_id, title, status) VALUES (5, 'Campaign Launch', 'Pending');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'Technical Support');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 5, 'Manager');