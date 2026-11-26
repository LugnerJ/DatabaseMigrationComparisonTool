DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP TABLE IF EXISTS regional_offices;
DROP TABLE IF EXISTS corporate_assets;
DROP TABLE IF EXISTS asset_categories;
DROP TABLE IF EXISTS inventory_logs;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE regional_offices (
    office_id INT PRIMARY KEY,
    office_name VARCHAR(255),
    region_code VARCHAR(10),
    established_date DATE,
    budget_allocation DECIMAL(15,2)
);
CREATE TABLE company_branches (
    branch_id INT PRIMARY KEY,
    office_id INT REFERENCES regional_offices(office_id),
    branch_location VARCHAR(255),
    is_active BOOLEAN
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    branch_id INT REFERENCES company_branches(branch_id),
    dept_name VARCHAR(100),
    head_count INT,
    performance_score DECIMAL(5,2)
);
CREATE TABLE employee_details (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    hire_date DATE,
    salary_base DECIMAL(12,2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employee_details(emp_id),
    role_description TEXT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employee_details(emp_id),
    task_name VARCHAR(255),
    priority_level INT,
    deadline_timestamp TIMESTAMP
);
CREATE TABLE asset_categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);
CREATE TABLE corporate_assets (
    asset_id INT PRIMARY KEY,
    category_id INT REFERENCES asset_categories(category_id),
    asset_name VARCHAR(255),
    acquisition_cost DECIMAL(15,2),
    purchase_date DATE
);
CREATE TABLE inventory_logs (
    log_id INT PRIMARY KEY,
    asset_id INT REFERENCES corporate_assets(asset_id),
    log_timestamp TIMESTAMP,
    action_type VARCHAR(50),
    changed_by VARCHAR(100)
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT INSERT, UPDATE ON projects TO service_app_user;
GRANT INSERT, UPDATE ON project_tasks TO service_app_user;
GRANT INSERT, UPDATE ON project_members TO service_app_user;
INSERT INTO regional_offices (office_id, office_name, region_code, established_date, budget_allocation) VALUES (1, 'North HQ', 'US-N', '2020-01-01', 5000000.00);
INSERT INTO company_branches (branch_id, office_id, branch_location, is_active) VALUES (1, 1, 'Seattle', TRUE);
INSERT INTO departments (dept_id, branch_id, dept_name, head_count, performance_score) VALUES (1, 1, 'Engineering', 50, 95.5);
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email_address, hire_date, salary_base) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2021-05-15', 85000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status_code) VALUES (500, 'Migration Alpha', '2023-10-01', '2024-10-01', 'IN_PROGRESS');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (1, 500, 101, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, deadline_timestamp) VALUES (9001, 500, 101, 'Refactor Database', 1, '2023-12-31 23:59:59');
INSERT INTO asset_categories (category_id, category_name) VALUES (10, 'Hardware');
INSERT INTO corporate_assets (asset_id, category_id, asset_name, acquisition_cost, purchase_date) VALUES (2001, 10, 'Laptop M1', 2500.00, '2023-01-10');
INSERT INTO inventory_logs (log_id, asset_id, log_timestamp, action_type, changed_by) VALUES (1, 2001, '2023-01-10 10:00:00', 'INITIAL_PROVISION', 'system_admin');
INSERT INTO regional_offices (office_id, office_name, region_code, established_date, budget_allocation) VALUES (2, 'South HQ', 'US-S', '2021-02-01', 4500000.00);
INSERT INTO company_branches (branch_id, office_id, branch_location, is_active) VALUES (2, 2, 'Austin', TRUE);
INSERT INTO departments (dept_id, branch_id, dept_name, head_count, performance_score) VALUES (2, 2, 'Operations', 30, 88.0);
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email_address, hire_date, salary_base) VALUES (102, 2, 'Jane', 'Smith', 'jane.smith@company.com', '2022-06-20', 92000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status_code) VALUES (501, 'Legacy Cleanup', '2023-11-01', '2024-05-01', 'PLANNED');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (2, 501, 102, 'Project Manager');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, deadline_timestamp) VALUES (9002, 501, 102, 'Archive Old Tables', 2, '2024-04-30 17:00:00');
INSERT INTO asset_categories (category_id, category_name) VALUES (11, 'Software License');
INSERT INTO corporate_assets (asset_id, category_id, asset_name, acquisition_cost, purchase_date) VALUES (2002, 11, 'IDE Subscription', 500.00, '2023-02-01');
INSERT INTO inventory_logs (log_id, asset_id, log_timestamp, action_type, changed_by) VALUES (2, 2002, '2023-02-01 09:00:00', 'PROCUREMENT', 'procurement_dept');
INSERT INTO regional_offices (office_id, office_name, region_code, established_date, budget_allocation) VALUES (3, 'West HQ', 'US-W', '2022-03-01', 6000000.00);
INSERT INTO company_branches (branch_id, office_id, branch_location, is_active) VALUES (3, 3, 'San Francisco', TRUE);
INSERT INTO departments (dept_id, branch_id, dept_name, head_count, performance_score) VALUES (3, 3, 'Marketing', 20, 91.2);
INSERT INTO employee_details (emp_id, dept_id, first_name, last_name, email_address, hire_date, salary_base) VALUES (103, 3, 'Robert', 'Brown', 'robert.b@company.com', '2023-01-10', 75000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status_code) VALUES (502, 'Rebranding', '2023-12-01', '2024-06-01', 'ACTIVE');
INSERT INTO project_members (member_id, project_id, emp_id, role_description) VALUES (3, 502, 103, 'Creative Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority_level, deadline_timestamp) VALUES (9003, 502, 103, 'Design Asset Review', 3, '2024-03-01 12:00:00');
INSERT INTO asset_categories (category_id, category_name) VALUES (12, 'Furniture');
INSERT INTO corporate_assets (asset_id, category_id, asset_name, acquisition_cost, purchase_date) VALUES (2003, 12, 'Standing Desk', 800.00, '2023-03-15');
INSERT INTO inventory_logs (log_id, asset_id, log_timestamp, action_type, changed_by) VALUES (3, 2003, '2023-03-15 14:00:00', 'ASSET_ASSIGNMENT', 'hr_desk');
ALTER TABLE regional_offices ADD COLUMN region_description TEXT DEFAULT 'Default regional metadata description for system tracking purposes and organizational compliance reporting';
ALTER TABLE company_branches ADD COLUMN branch_code VARCHAR(10) DEFAULT 'BR-000';
ALTER TABLE departments ADD COLUMN department_contact_phone VARCHAR(20) DEFAULT '000-000-0000';
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100) DEFAULT '';
ALTER TABLE projects ADD COLUMN project_lead_id INT REFERENCES employee_details(emp_id);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN task_description TEXT DEFAULT 'No description provided';
ALTER TABLE asset_categories ADD COLUMN category_code VARCHAR(5) DEFAULT 'CAT-0';
ALTER TABLE corporate_assets ADD COLUMN serial_number VARCHAR(100) DEFAULT 'N/A';
ALTER TABLE inventory_logs ADD COLUMN transaction_notes TEXT DEFAULT 'Standard system update log entry';