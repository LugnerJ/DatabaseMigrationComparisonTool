DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(20)
);
CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(20, 2),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(250),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated NUMERIC(20, 2),
    owner_id INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2)
);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 92000.00);
INSERT INTO company_departments (dept_id, dept_name, location_city, budget) VALUES (101, 'Engineering', 'New York', 500000.00);
INSERT INTO company_departments (dept_id, dept_name, location_city, budget) VALUES (102, 'Marketing', 'San Francisco', 300000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated) VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 150000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, budget_allocated) VALUES (5002, 'Brand Overhaul', '2023-06-01', '2023-12-31', 2, 75000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (9001, 5001, 'Configure Load Balancer', 1, '2023-05-15 17:00:00', 40.5);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (9002, 5001, 'Database Sharding', 2, '2023-06-20 17:00:00', 80.0);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (9003, 5002, 'Social Media Campaign', 1, '2023-08-01 12:00:00', 25.0);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, estimated_hours) VALUES (9004, 5002, 'Logo Redesign', 2, '2023-09-15 09:00:00', 15.5);
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT ALL PRIVILEGES ON employees TO project_manager;
GRANT ALL PRIVILEGES ON company_departments TO project_manager;
GRANT ALL PRIVILEGES ON projects TO project_manager;
GRANT ALL PRIVILEGES ON project_tasks TO project_manager;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN corporate_fax VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN operating_region VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE company_departments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_control_check BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_approved_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN task_archived BOOLEAN;