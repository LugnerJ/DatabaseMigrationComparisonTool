DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(200),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON project_tasks TO auditor;
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 92000.00);
INSERT INTO departments (department_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (department_name, location) VALUES ('Marketing', 'Building B');
INSERT INTO projects (project_name, budget, department_id) VALUES ('Database Migration', 50000.00, 1);
INSERT INTO projects (project_name, budget, department_id) VALUES ('Q3 Campaign', 30000.00, 2);
INSERT INTO project_tasks (project_id, task_name, status, priority) VALUES (1, 'Schema Design', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, task_name, status, priority) VALUES (1, 'Data Validation', 'PENDING', 2);
INSERT INTO project_tasks (project_id, task_name, status, priority) VALUES (2, 'Ad Creative', 'COMPLETED', 3);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 20);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (3, 1, 10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skills_required TEXT;
ALTER TABLE project_members ADD COLUMN current_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN steering_committee_lead INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN creation_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN archiving_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN preferred_work_days VARCHAR(50);
ALTER TABLE project_members ADD COLUMN max_hours_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN overtime_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN tool_used VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_standard_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_subcontractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_indicator VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN impact_factor INTEGER;