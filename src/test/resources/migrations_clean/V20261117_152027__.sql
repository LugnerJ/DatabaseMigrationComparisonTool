DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(employee_id),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    priority_level INTEGER,
    phase_name VARCHAR(50),
    client_name VARCHAR(255),
    is_internal BOOLEAN
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_per_week INTEGER,
    start_date DATE,
    end_date DATE,
    is_billable BOOLEAN
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    deadline DATE,
    completion_percentage INTEGER,
    is_blocked BOOLEAN,
    notes TEXT,
    category VARCHAR(100),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(50)
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
INSERT INTO departments VALUES (1, 'Engineering', 5000000, 'Alice Smith', 'Building A', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Sales', 2000000, 'Bob Jones', 'Building B', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, 95000, 'Lead Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 1, 92000, 'Senior Developer');
INSERT INTO projects (project_id, name, start_date, end_date, status, project_lead_id) VALUES (101, 'Alpha', '2023-01-01', '2024-01-01', 'Active', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, deadline, completion_percentage, severity) VALUES (1001, 101, 2, 'Database Schema Design', '2023-06-01', 100, 'High');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, deadline, completion_percentage, severity) VALUES (1002, 101, 2, 'API Implementation', '2023-07-01', 80, 'Medium');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, deadline, completion_percentage, severity) VALUES (1003, 101, 1, 'Deployment Pipeline', '2023-08-01', 50, 'High');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_vendor VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_vendor VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by VARCHAR(100);
INSERT INTO departments VALUES (3, 'HR', 1000000, 'Charlie Day', 'Building C', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Marketing', 1500000, 'Diana Ross', 'Building D', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (3, 'Charlie', 'Day', 'charlie.day@example.com', 3, 85000, 'HR Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, job_title) VALUES (4, 'Diana', 'Ross', 'diana.ross@example.com', 4, 88000, 'Marketing Lead');
INSERT INTO projects (project_id, name, start_date, end_date, status, project_lead_id) VALUES (102, 'Beta', '2023-02-01', '2024-02-01', 'Planning', 3);
INSERT INTO projects (project_id, name, start_date, end_date, status, project_lead_id) VALUES (103, 'Gamma', '2023-03-01', '2024-03-01', 'On-Hold', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, deadline, completion_percentage, severity) VALUES (1004, 102, 3, 'Policy Review', '2023-09-01', 20, 'Low');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, deadline, completion_percentage, severity) VALUES (1005, 103, 4, 'Campaign Launch', '2023-10-01', 0, 'Medium');
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Developer';
UPDATE projects SET status = 'Completed' WHERE status = 'Active' AND end_date < '2023-12-31';
UPDATE project_tasks SET severity = 'Critical' WHERE completion_percentage < 50 AND deadline < '2023-11-01';
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Engineering';
UPDATE employees SET is_active = FALSE WHERE email = 'old.employee@example.com';