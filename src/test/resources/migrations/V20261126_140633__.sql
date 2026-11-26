DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    role_type VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE,
    role_description TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (id, name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (id, name, budget, location) VALUES (2, 'Marketing', 200000, 'Building B');
INSERT INTO departments (id, name, budget, location) VALUES (3, 'Human Resources', 150000, 'Building C');
INSERT INTO departments (id, name, budget, location) VALUES (4, 'Sales', 300000, 'Building A');
INSERT INTO departments (id, name, budget, location) VALUES (5, 'Finance', 250000, 'Building B');

INSERT INTO employees (id, first_name, last_name, department_id, email, hire_date, salary, role_type) VALUES (1, 'John', 'Doe', 1, 'john.doe@example.com', '2022-01-10', 85000, 'Developer');
INSERT INTO employees (id, first_name, last_name, department_id, email, hire_date, salary, role_type) VALUES (2, 'Jane', 'Smith', 2, 'jane.smith@example.com', '2021-05-15', 75000, 'Manager');
INSERT INTO employees (id, first_name, last_name, department_id, email, hire_date, salary, role_type) VALUES (4, 'Bob', 'Brown', 4, 'bob.b@example.com', '2019-03-12', 90000, 'Sales Rep');
INSERT INTO employees (id, first_name, last_name, department_id, email, hire_date, salary, role_type) VALUES (5, 'Charlie', 'Davis', 5, 'charlie.d@example.com', '2022-09-01', 82000, 'Accountant');
INSERT INTO employees (id, first_name, last_name, department_id, email, hire_date, salary, role_type) VALUES (6, 'Alice', 'Johnson', 3, 'alice.j@example.com', '2020-11-20', 65000, 'Recruiter');

INSERT INTO projects (id, title, department_id, start_date, end_date, priority_level) VALUES (1, 'Cloud Migration', 1, '2023-06-01', '2024-06-01', 1);
INSERT INTO projects (id, title, department_id, start_date, end_date, priority_level) VALUES (2, 'Market Expansion', 2, '2023-09-01', '2024-09-01', 2);
INSERT INTO projects (id, title, department_id, start_date, end_date, priority_level) VALUES (3, 'Q4 Financial Audit', 5, '2023-10-01', '2023-12-31', 1);
INSERT INTO projects (id, title, department_id, start_date, end_date, priority_level) VALUES (4, 'Sales Growth', 4, '2023-01-01', '2023-12-31', 3);

INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date, estimated_hours) VALUES (1, 'Setup Database Servers', 1, 'In Progress', '2023-08-01 17:00:00', 40);
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date, estimated_hours) VALUES (2, 'Conduct Market Research', 2, 'Pending', '2023-10-15 12:00:00', 120);
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date, estimated_hours) VALUES (3, 'Prepare Ledger Reports', 6, 'In Progress', '2023-11-01 09:00:00', 80);
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date, estimated_hours) VALUES (1, 'API Documentation', 1, 'Pending', '2023-11-15 17:00:00', 20);
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date, estimated_hours) VALUES (2, 'Design Campaign Materials', 2, 'Not Started', '2023-12-01 17:00:00', 60);
INSERT INTO project_tasks (project_id, description, assigned_to, status, due_date, estimated_hours) VALUES (3, 'Audit Compliance Review', 6, 'Not Started', '2023-12-15 17:00:00', 100);

INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (1, 1, '2023-06-01', 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (2, 2, '2023-09-01', 'Project Manager');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (6, 3, '2023-10-01', 'Lead Auditor');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (1, 1, '2023-06-01', 'Backend Developer');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (5, 4, '2023-01-01', 'Sales Support');
INSERT INTO project_assignments (employee_id, project_id, assignment_date, role_description) VALUES (4, 4, '2023-02-01', 'Hiring Specialist');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN site_location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN qualification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_ref_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN legal_entity VARCHAR(255);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_assessment TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN address_line_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_factor INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN address_line_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN required_skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN country_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN current_passport_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN work_order_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_logged_total NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN revision_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_approval_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement_target VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_execution_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN compensation_adjustment NUMERIC(10, 2);