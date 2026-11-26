DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER,
    salary INTEGER,
    status VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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

INSERT INTO departments (name, location, budget, established_date) VALUES ('Engineering', 'Building A', 5000000, '2020-01-01');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Marketing', 'Building B', 2000000, '2020-02-01');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Finance', 'Building A', 3500000, '2020-03-01');
INSERT INTO departments (name, location, budget, established_date) VALUES ('HR', 'Building C', 1500000, '2020-04-01');
INSERT INTO departments (name, location, budget, established_date) VALUES ('Research', 'Building D', 8000000, '2020-05-01');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', '2021-01-15', 1, 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-02-20', 1, 98000, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 2, 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Bob', 'White', 'bob.white@corp.com', '2021-04-05', 3, 92000, 'Active');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, status) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', '2021-05-12', 4, 75000, 'Active');

INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, description) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1, 'Migrate servers to cloud');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, description) VALUES ('New Website', '2024-02-01', '2024-08-31', 2, 2, 'Redesign company website');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, description) VALUES ('Budget Audit', '2024-03-01', '2024-06-30', 3, 4, 'Annual financial audit');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, due_date, status) VALUES (1, 'Requirement Analysis', 40, 35, '2024-02-01', 'Completed');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, due_date, status) VALUES (1, 'Architecture Design', 80, 0, '2024-04-01', 'Pending');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, due_date, status) VALUES (2, 'UX Prototype', 60, 50, '2024-03-15', 'In Progress');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Cloud Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Financial Analyst');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employee_details ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_details ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;