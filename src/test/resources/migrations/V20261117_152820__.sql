DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS read_only_user;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    project_lead_id INTEGER
);
CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    description TEXT,
    assigned_to_employee_id INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_weight INTEGER
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO service_admin;
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Marketing', 'San Francisco', 2500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (3, 'Human Resources', 'Chicago', 1000000.00);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (4, 'Sales', 'Los Angeles', 3000000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 88000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 75000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 120000.00, 'SAL');
INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (500, 'Cloud Migration', '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (501, 'Mobile App Launch', '2023-02-15', 'PLANNED', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, priority_weight) VALUES (1001, 500, 'Setup VPC', 'Configure network infrastructure', 101, '2023-03-01', 40, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, priority_weight) VALUES (1002, 500, 'Database Migration', 'Migrate production data', 102, '2023-04-01', 80, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, priority_weight) VALUES (1003, 501, 'Market Research', 'Competitor analysis', 103, '2023-05-01', 20, 3);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN confidentiality_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role_description SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code, middle_name) VALUES (105, 'Eve', 'Adams', 'eve@company.com', 92000.00, 'HR', 'Marie');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code, middle_name) VALUES (106, 'Frank', 'Castle', 'frank@company.com', 85000.00, 'ENG', 'J');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code, middle_name) VALUES (107, 'Grace', 'Hopper', 'grace@company.com', 110000.00, 'ENG', 'Brewster');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code, middle_name) VALUES (108, 'Hank', 'Pym', 'hank@company.com', 98000.00, 'ENG', 'Jonathan');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code, middle_name) VALUES (109, 'Ivy', 'Pepper', 'ivy@company.com', 72000.00, 'MKT', 'Rose');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_code, middle_name) VALUES (110, 'Jack', 'Torrance', 'jack@company.com', 65000.00, 'SAL', 'Daniel');
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1004, 500, 'Security Audit', 'Review firewall rules', 107, '2023-06-01', 30, 8);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1005, 501, 'UI Design', 'Sketch mockups', 109, '2023-07-01', 50, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1006, 501, 'Integration', 'API endpoints', 108, '2023-08-01', 60, 7);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1007, 500, 'Data Backup', 'Backup legacy systems', 106, '2023-09-01', 10, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1008, 500, 'Refactoring', 'Cleaning up legacy code', 101, '2023-10-01', 100, 9);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1009, 501, 'QA Testing', 'Testing edge cases', 107, '2023-11-01', 40, 6);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1010, 500, 'Performance Tuning', 'Optimize DB queries', 102, '2023-12-01', 70, 7);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1011, 501, 'Deployment', 'Release to production', 108, '2024-01-01', 20, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1012, 501, 'Post-Launch Review', 'Review metrics', 103, '2024-02-01', 15, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1013, 500, 'Final Report', 'Generate documentation', 101, '2024-03-01', 25, 4);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1014, 500, 'Stakeholder Sync', 'Final presentation', 101, '2024-04-01', 5, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_to_employee_id, due_date, estimated_hours, complexity_score) VALUES (1015, 501, 'Bug Fixes', 'Fix known issues', 108, '2024-05-01', 30, 6);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_wing VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE departments ADD COLUMN department_color_code VARCHAR(7);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE projects ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN regional_focus VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN invoice_prefix VARCHAR(10);
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);