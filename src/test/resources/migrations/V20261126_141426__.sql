DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER DEFAULT 1
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL,
    head_of_dept INTEGER REFERENCES employees(employee_id),
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    asset_name VARCHAR(200) NOT NULL,
    purchase_value NUMERIC(12, 2),
    acquisition_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(20) DEFAULT 'PLANNING'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    completed_at TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON employees, departments, projects TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN total_budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN primary_client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN allows_remote_work BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_external_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_wing_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN requires_manager_approval BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
INSERT INTO employees (first_name, last_name, email) VALUES ('Admin', 'System', 'admin@corp.local');
INSERT INTO departments (dept_name) VALUES ('Engineering');
INSERT INTO departments (dept_name) VALUES ('Human Resources');
INSERT INTO departments (dept_name) VALUES ('Finance');
INSERT INTO departments (dept_name) VALUES ('Marketing');
INSERT INTO departments (dept_name) VALUES ('Logistics');
INSERT INTO projects (project_name, department_id) VALUES ('Alpha Migration', 1);
INSERT INTO projects (project_name, department_id) VALUES ('Beta Integration', 1);
INSERT INTO projects (project_name, department_id) VALUES ('Gamma Payroll', 3);
INSERT INTO projects (project_name, department_id) VALUES ('Delta Hiring', 2);
INSERT INTO projects (project_name, department_id) VALUES ('Epsilon Delivery', 5);
INSERT INTO projects (project_name, department_id) VALUES ('Zeta Growth', 4);
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Schema Validation');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Data Consistency Check');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'API Endpoint Setup');
INSERT INTO project_tasks (project_id, task_description) VALUES (2, 'OAuth Implementation');
INSERT INTO project_tasks (project_id, task_description) VALUES (3, 'Tax Calculation Logic');
INSERT INTO project_tasks (project_id, task_description) VALUES (3, 'Reporting Engine');
INSERT INTO project_tasks (project_id, task_description) VALUES (4, 'Portal Deployment');
INSERT INTO project_tasks (project_id, task_description) VALUES (5, 'Fleet Management App');
INSERT INTO project_tasks (project_id, task_description) VALUES (6, 'Customer Outreach');
INSERT INTO project_tasks (project_id, task_description) VALUES (6, 'Brand Refresh');