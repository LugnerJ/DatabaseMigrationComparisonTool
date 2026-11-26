DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50),
    estimated_hours INTEGER
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_percentage INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN language_skill VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN location_site VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN infrastructure_required BOOLEAN;
ALTER TABLE projects ADD COLUMN legal_clearance_status BOOLEAN;
ALTER TABLE projects ADD COLUMN financial_audit_date DATE;
ALTER TABLE projects ADD COLUMN qms_certified BOOLEAN;
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN backlog_priority INTEGER;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 75000);
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000);
INSERT INTO projects (project_name, department_id, priority_level) VALUES ('Cloud Migration', 1, 1);
INSERT INTO project_tasks (project_id, task_description, status) VALUES (1, 'Initial assessment', 'In Progress');