DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER,
    description TEXT
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Alpha', 'Active', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Beta', 'Pending', 2);
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Requirement Analysis', 'Initial documentation phase');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'System Architecture', 'Design database schema');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (2, 'Market Survey', 'Analyze competitor trends');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (2, 'Launch Campaign', 'Prepare social media assets');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Coordinator');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 1, 'Consultant');
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2019-03-10', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'White', 'bob.w@corp.com', '2022-07-20', 4);
INSERT INTO projects (project_name, status, priority) VALUES ('Gamma', 'Planning', 3);
INSERT INTO projects (project_name, status, priority) VALUES ('Delta', 'Completed', 1);
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Hiring Sprint', 'Interview 20 candidates');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (4, 'Q4 Sales Report', 'Summary of quarterly revenue');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Policy Review', 'Update vacation guidelines');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (4, 'Client Outreach', 'Call top 50 accounts');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 3, 'HR Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 4, 'Sales Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 3, 'Consultant');
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building E', 200000);
INSERT INTO departments (name, location, budget) VALUES ('IT Support', 'Building F', 150000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Green', 'c.green@corp.com', '2018-11-02', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('David', 'Blue', 'd.blue@corp.com', '2023-02-14', 6);
INSERT INTO projects (project_name, status, priority) VALUES ('Epsilon', 'Active', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Zeta', 'Active', 2);
INSERT INTO project_tasks (project_id, task_name, description) VALUES (5, 'Contract Audit', 'Verify vendor agreements');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (6, 'Server Patching', 'Update OS to latest version');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (5, 'Data Privacy Review', 'GDPR compliance check');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (6, 'Network Security Audit', 'Firewall configuration check');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 5, 'Compliance Officer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (6, 6, 'SysAdmin');
INSERT INTO project_members (project_id, employee_id, role) VALUES (5, 6, 'Consultant');
INSERT INTO project_members (project_id, employee_id, role) VALUES (6, 5, 'Consultant')