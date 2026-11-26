DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;

CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    ssn VARCHAR(20),
    emergency_contact VARCHAR(255),
    blood_type VARCHAR(5),
    home_address TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INT
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000.00, 'Building B');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Beta', '2023-06-01', '2024-06-01', 'Planning');

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Schema Design', '2023-03-01', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Data Migration', '2023-08-01', FALSE);

INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, employee_id, hours_allocated) VALUES (1, 2, 20);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE employee_details ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN manager_employee_id INT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN salary_grade INT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_summary TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN weight_factor INT;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN priority_weight INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE project_milestones ADD COLUMN risk_score INT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN hr_contact_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_email_alias VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employee_details ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_contact_id INT;
ALTER TABLE employee_details ADD COLUMN citizenship_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN release_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE project_milestones ADD COLUMN internal_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN public_facing BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_role_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE departments ADD COLUMN head_office_id INT;
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN tracking_code VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_employee_id INT;
ALTER TABLE projects ADD COLUMN architecture_style VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20)