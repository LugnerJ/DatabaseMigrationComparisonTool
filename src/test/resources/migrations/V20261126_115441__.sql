DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    status VARCHAR(50),
    department_code CHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    priority_level INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    birth_date DATE,
    is_full_time BOOLEAN
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_estimate INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    project_lead_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    notes TEXT,
    version_number INTEGER,
    is_confidential BOOLEAN,
    project_category VARCHAR(100)
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority VARCHAR(50),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_logged INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked INTEGER,
    work_date DATE,
    comments TEXT,
    verified_by INTEGER,
    verification_date TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON project_assignments TO developer_role;
GRANT developer_role TO employee_user;
INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'Building A', 500000, 'ENG-001');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Marketing', 'Building B', 200000, 'MKT-001');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Human Resources', 'Building A', 100000, 'HR-001');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Finance', 'Building C', 300000, 'FIN-001');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Research', 'Building D', 800000, 'RND-001');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('John', 'Doe', 'jdoe@corp.com', 1, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Jane', 'Smith', 'jsmith@corp.com', 1, 'Manager');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Alice', 'Brown', 'abrown@corp.com', 2, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Bob', 'Wilson', 'bwilson@corp.com', 3, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, job_title) VALUES ('Charlie', 'Davis', 'cdavis@corp.com', 4, 'Accountant');
INSERT INTO projects (project_name, department_id, status) VALUES ('Cloud Migration', 1, 'Active');
INSERT INTO projects (project_name, department_id, status) VALUES ('SEO Optimization', 2, 'Active');
INSERT INTO projects (project_name, department_id, status) VALUES ('Recruitment Drive', 3, 'Planning');
INSERT INTO projects (project_name, department_id, status) VALUES ('Audit 2024', 4, 'Delayed');
INSERT INTO projects (project_name, department_id, status) VALUES ('New Product R&D', 5, 'Active');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Define Architecture', 1, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Migration', 1, 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (2, 'Keyword Analysis', 3, 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (3, 'Job Board Setup', 4, 'Low');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (5, 'Prototype V1', 1, 'Critical');
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (1, 1, 8);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (2, 1, 4);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (3, 3, 6);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (4, 4, 2);
INSERT INTO project_assignments (task_id, employee_id, hours_worked) VALUES (5, 1, 10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_charter TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE departments ADD COLUMN is_service_department BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN revenue_stream VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20)