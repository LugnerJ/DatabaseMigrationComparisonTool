DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT,
    is_critical BOOLEAN
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 400000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Robert', 'Brown', 'robert.b@corp.com', '2019-11-05', 75000.00, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (3, 'Emily', 'Davis', 'emily.d@corp.com', '2022-06-10', 65000.00, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (4, 'Michael', 'Wilson', 'michael.w@corp.com', '2018-08-30', 95000.00, 'Active');

INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (1, 'Cloud Migration', 'Migrating data to cloud', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (2, 'Global Campaign', 'New marketing strategy', '2023-05-01', '2023-11-01', 2);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (3, 'Portal Redesign', 'New employee portal', '2023-02-01', '2023-08-01', 3);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (4, 'Audit 2023', 'Annual financial audit', '2023-09-01', '2023-12-01', 1);
INSERT INTO projects (department_id, title, description, start_date, end_date, priority) VALUES (5, 'CRM Update', 'Update customer database', '2023-03-01', '2023-06-01', 2);

INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, is_critical) VALUES (1, 'Setup environment', 40, 35, 100, TRUE);
INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, is_critical) VALUES (1, 'Data migration', 120, 100, 80, TRUE);
INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, is_critical) VALUES (2, 'Social media ads', 60, 50, 50, FALSE);
INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, is_critical) VALUES (3, 'UX Research', 30, 30, 100, FALSE);
INSERT INTO tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, is_critical) VALUES (5, 'User training', 20, 5, 10, FALSE);

INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (2, 3, 'Marketing Lead', '2023-05-02');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (3, 4, 'HR Specialist', '2023-02-02');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (5, 5, 'Financial Analyst', '2023-03-02');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN deadline DATE;
ALTER TABLE tasks ADD COLUMN assigned_to_employee INT REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN site_manager_id INT;
ALTER TABLE tasks ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE tasks ADD COLUMN stage VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN grade_level INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_assignments ADD COLUMN work_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INT;
ALTER TABLE departments ADD COLUMN capacity INT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_id INT;
ALTER TABLE projects ADD COLUMN final_report_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE tasks ADD COLUMN secondary_employee_id INT REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE projects ADD COLUMN revenue_goal NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_system_id INT;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INT;
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_count INT;
ALTER TABLE tasks ADD COLUMN risk_assessment_date DATE;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_expiry_date DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE tasks ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN clearance_access_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN supervisor_id INT;
ALTER TABLE project_assignments ADD COLUMN task_authorization_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE departments ADD COLUMN power_consumption_estimate NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN completion_verification_date DATE;
ALTER TABLE project_assignments ADD COLUMN system_access_level INT;
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(50)