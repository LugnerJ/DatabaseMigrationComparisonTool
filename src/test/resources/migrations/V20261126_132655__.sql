DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    job_title VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_description TEXT,
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Research', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Development', 'Building B', 750000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, project_code) VALUES (101, 'Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 'PRJ-001');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, project_code) VALUES (102, 'Beta', '2023-06-01', '2024-06-01', 'Planning', 2, 'PRJ-002');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 85000.00, 'Senior Researcher');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 2, 92000.00, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description, hours_allocated) VALUES (1, 1, 101, '2023-02-01', 'Lead Investigator', 40);
INSERT INTO project_assignments (assignment_id, emp_id, project_id, assigned_date, role_description, hours_allocated) VALUES (2, 2, 102, '2023-07-01', 'Software Architect', 35);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN contractor_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE employees RENAME COLUMN job_title TO current_title;
ALTER TABLE employees RENAME COLUMN hire_date TO date_of_joining;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE projects RENAME COLUMN project_name TO project_title;
ALTER TABLE projects RENAME COLUMN project_code TO project_identifier;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_description;
ALTER TABLE project_assignments RENAME COLUMN hours_allocated TO total_hours;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(14, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(320);
ALTER TABLE project_assignments ALTER COLUMN is_billable SET DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE departments ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN base_salary_adjustment NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_due_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(150);
ALTER TABLE projects ADD COLUMN operational_cost NUMERIC(14, 2);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN review_comments TEXT;
ALTER TABLE project_assignments ADD COLUMN project_lead_emp_id INTEGER;
ALTER TABLE projects ADD COLUMN is_internal_project BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN hardware_requirements TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN offsite_access_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vehicle_assigned_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN public_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_level_required INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_person_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN support_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN project_module_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_urgency_level INTEGER;
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_file_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_estimate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE project_assignments ADD COLUMN timesheet_submitted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;