DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    priority INTEGER DEFAULT 1,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    role VARCHAR(50)
);
CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    acquired_date DATE
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_description TEXT,
    assigned_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, role) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 75000, 'Junior Dev');
INSERT INTO projects (title, description, department_id, status) VALUES ('Migration Project', 'Database upgrade', 1, 'In Progress');
INSERT INTO project_assignments (project_id, employee_id, role_in_project) VALUES (1, 1, 'Project Manager');
INSERT INTO employee_tasks (employee_id, task_description, estimated_hours) VALUES (1, 'Optimize queries', 20);
INSERT INTO employee_tasks (employee_id, task_description, estimated_hours) VALUES (2, 'Document schema', 10);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE employee_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER;
ALTER TABLE employee_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN benefits_package VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN primary_system_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN milestone_marker VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN effort_log TEXT;
ALTER TABLE departments ADD COLUMN printer_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN portal_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN validation_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN sector_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN dependency_group_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN bonus_tier INTEGER;
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_review_score NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN scope_statement TEXT;
ALTER TABLE project_assignments ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_label VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_balance INTEGER;
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_alias VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_tracking_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_expiry_date DATE;
ALTER TABLE employee_tasks ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_code VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN task_category_id INTEGER;
ALTER TABLE departments ADD COLUMN network_subnet VARCHAR(50);
ALTER TABLE employees ADD COLUMN public_profile_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN tenant_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_hierarchy_level INTEGER;
ALTER TABLE employee_tasks ADD COLUMN quality_check_passed BOOLEAN;