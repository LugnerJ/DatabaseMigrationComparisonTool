DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employee_attendance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    founded_date DATE,
    industry VARCHAR(100),
    annual_revenue NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(50),
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10),
    office_location VARCHAR(255),
    budget_allocation NUMERIC(12, 2),
    manager_name VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    total_estimated_hours INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(12, 2),
    is_manager BOOLEAN
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    hours_logged INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assignment_start DATE
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    quantity INTEGER,
    purchase_cost NUMERIC(10, 2),
    last_maintenance_date DATE
);
CREATE TABLE employee_attendance (
    attendance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    check_in_time TIMESTAMP,
    check_out_time TIMESTAMP,
    is_present BOOLEAN
);
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON department_resources TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager;
INSERT INTO organizations (org_id, org_name, founded_date, industry, annual_revenue, is_active, region, headquarters_address, contact_email) VALUES (1, 'Tech Innovations', '2020-01-01', 'Software', 5000000.00, TRUE, 'North America', '123 Tech Way, Silicon Valley, CA', 'contact@techinnovations.com');
INSERT INTO departments (dept_id, org_id, dept_name, dept_code, office_location, budget_allocation, manager_name) VALUES (1, 1, 'Engineering', 'ENG', 'Floor 1', 1000000.00, 'Jane Doe');
INSERT INTO projects (project_id, dept_id, project_name, start_date, end_date, priority_level, status, total_estimated_hours) VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 5000);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, job_title, salary, is_manager) VALUES (1, 1, 'John', 'Smith', 'jsmith@techinnovations.com', '2020-05-15', 'Lead Engineer', 120000.00, TRUE);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, deadline, is_completed) VALUES (1, 1, 'API Integration', '2023-06-01', FALSE);
INSERT INTO employee_tasks (task_id, emp_id, project_id, task_description, assigned_date, due_date, hours_logged) VALUES (1, 1, 1, 'Setup CI/CD Pipeline', '2023-02-01', '2023-02-15', 40);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, assignment_start) VALUES (1, 1, 1, 'Team Lead', '2023-01-01');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, purchase_cost, last_maintenance_date) VALUES (1, 1, 'High End Server', 5, 15000.00, '2023-01-10');
INSERT INTO employee_attendance (attendance_id, emp_id, check_in_time, check_out_time, is_present) VALUES (1, 1, '2023-03-01 09:00:00', '2023-03-01 17:00:00', TRUE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN assigned_department_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employee_attendance ADD COLUMN location_tracked VARCHAR(100);
ALTER TABLE employee_attendance ADD COLUMN manual_override BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN is_publicly_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_virtual_office BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_contact_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_externally_funded BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE employee_attendance ADD COLUMN device_id VARCHAR(100);
ALTER TABLE employee_attendance ADD COLUMN notes TEXT;
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(255);
ALTER TABLE organizations ADD COLUMN corporate_charter_date DATE;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN assignment_end DATE;
ALTER TABLE department_resources ADD COLUMN status_condition VARCHAR(50);
ALTER TABLE employee_attendance ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN owner_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE department_resources ADD COLUMN storage_location VARCHAR(255);
ALTER TABLE employee_attendance ADD COLUMN remote_ip_address VARCHAR(45);