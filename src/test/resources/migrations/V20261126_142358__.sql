DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary DECIMAL(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    project_status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    estimated_hours DECIMAL(6, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000.00);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level, project_status) VALUES (1, 'Database Migration', '2023-10-01', 1, 1, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1, 1, 'Analyze existing schema', 1, '2023-11-01', 40.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (2, 1, 'Draft new DDL', 2, '2023-11-15', 30.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (3, 1, 'Execute migration', 1, '2023-12-01', 20.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (4, 1, 'Verify data integrity', 2, '2023-12-15', 50.00);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (5, 1, 'Final cleanup', 1, '2023-12-20', 10.00);

ALTER TABLE employees ADD COLUMN personal_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(15);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN client_identifier VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE project_members ADD COLUMN assigned_role_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(15);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN operating_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(34);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN external_reporting_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_spent_total DECIMAL(10, 2);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_grade_level INTEGER;
ALTER TABLE projects ADD COLUMN scope_document_link TEXT;
ALTER TABLE departments ADD COLUMN hr_business_partner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE employees ADD COLUMN passport_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_approved BOOLEAN;
ALTER TABLE departments ADD COLUMN capacity_utilization_target DECIMAL(5, 2);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN closure_date DATE;
ALTER TABLE departments ADD COLUMN tax_jurisdiction_code VARCHAR(10)