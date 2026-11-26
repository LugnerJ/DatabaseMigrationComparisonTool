DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours NUMERIC(5, 1)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 3, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 5, 95000);

INSERT INTO projects (project_name, status, priority) VALUES ('Migration A', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Refactor B', 'Pending', 2);
INSERT INTO projects (project_name, status, priority) VALUES ('Audit C', 'Completed', 1);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 1, 10.5);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Configure Networking', 2, 5.0);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Review Code', 5, 20.0);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting database setup');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Checking requirements');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 5, 'Looks good to proceed');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'System Administrator');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 5, 'Architect');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verified_by INTEGER;
ALTER TABLE projects ADD COLUMN partner_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN sales_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE projects ADD COLUMN roadmap_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN regulatory_compliance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN software_requirements TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN exit_strategy TEXT;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_period_months INTEGER;
ALTER TABLE employees ADD COLUMN onboarding_completed BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN exit_date DATE;
ALTER TABLE projects ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN bandwidth_allocation_mbps INTEGER;
ALTER TABLE employees ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN energy_consumption_kwh NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_clearance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE employees ADD COLUMN sabbatical_start_date DATE;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(50)