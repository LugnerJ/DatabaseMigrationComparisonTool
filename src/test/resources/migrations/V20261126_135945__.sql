DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10),
    headcount INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    is_contractor BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    client_name VARCHAR(255),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    is_urgent BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    tags TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    complexity_score INTEGER,
    created_by VARCHAR(100),
    review_status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_date DATE,
    hours_per_week INTEGER,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    internal_reference_code VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO junior_developer;
GRANT SELECT ON employees TO junior_developer;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_comment TEXT;
ALTER TABLE tasks ADD COLUMN needs_qa BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_accounting_code VARCHAR(50);
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Engineering', 'Building A', 5000000, 'Alice Smith');
INSERT INTO departments (name, location, budget, manager_name) VALUES ('Human Resources', 'Building B', 1000000, 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 'Senior Engineer', 120000);
INSERT INTO employees (first_name, last_name, email, department_id, job_title, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 'Junior Developer', 80000);
INSERT INTO projects (project_name, status, priority_level, lead_employee_id) VALUES ('Alpha Migration', 'In Progress', 1, 1);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Initial Schema Setup', 2, 40);
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 1, 'Technical Lead', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_name, assigned_date) VALUES (1, 2, 'Implementation Engineer', '2023-01-02');
UPDATE employees SET middle_name = 'Middle' WHERE first_name = 'John';
UPDATE projects SET internal_phase = 'Phase 1' WHERE project_name = 'Alpha Migration';
UPDATE tasks SET blocker_comment = 'None' WHERE title = 'Initial Schema Setup';
UPDATE departments SET headcount = 50 WHERE name = 'Engineering';
UPDATE departments SET headcount = 10 WHERE name = 'Human Resources';
UPDATE employees SET performance_rating = 5 WHERE first_name = 'John';
UPDATE employees SET performance_rating = 4 WHERE first_name = 'Jane';
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_budget_used INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_level_utilized VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building_floor INTEGER;
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_employee_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_support_function BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN corporate_entity_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN organizational_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_patch_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN management_level_code INTEGER;
ALTER TABLE employees ADD COLUMN is_on_probation BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resolution_date DATE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20)