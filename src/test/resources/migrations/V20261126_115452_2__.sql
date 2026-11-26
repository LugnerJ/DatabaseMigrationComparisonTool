DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER,
    manager_id INTEGER,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    office_phone VARCHAR(20),
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    department_id INTEGER,
    CONSTRAINT fk_dept_projects FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT ON projects TO hr_manager;

GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT ON employees TO project_lead;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Tokyo', 700000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 80000, 1, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-05-20', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-03-10', 60000, 2, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'White', 'bob.white@example.com', '2018-11-01', 75000, 3, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Charlie', 'Green', 'charlie.green@example.com', '2022-02-15', 70000, 4, 'Sales Associate');

INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, department_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 100000, 1);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, department_id) VALUES ('Global Recruitment', '2023-02-01', '2023-08-01', 'Planned', 2, 50000, 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, department_id) VALUES ('Market Expansion', '2023-03-01', '2024-03-01', 'In Progress', 3, 200000, 3);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, department_id) VALUES ('New Product Launch', '2023-04-01', '2023-10-01', 'Planned', 1, 150000, 4);
INSERT INTO projects (project_name, start_date, end_date, status, priority, budget_allocated, department_id) VALUES ('AI Research', '2023-05-01', '2025-05-01', 'In Progress', 1, 500000, 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Systems Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Recruiter');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Campaign Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (4, 5, 'Sales Representative');

INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, priority_level) VALUES (1, 1, 'DB Setup', 'Configure PostgreSQL', '2023-02-01', 40, 35, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, priority_level) VALUES (1, 2, 'API Design', 'Define REST Endpoints', '2023-03-01', 80, 70, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, priority_level) VALUES (2, 3, 'Screening', 'Interview candidates', '2023-04-01', 120, 100, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, priority_level) VALUES (3, 4, 'Content Creation', 'Write ad copies', '2023-05-01', 60, 55, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, due_date, estimated_hours, actual_hours, priority_level) VALUES (4, 5, 'Customer Outreach', 'Contact lead list', '2023-06-01', 50, 45, 1);

ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN severity INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN is_full_time SET DEFAULT TRUE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN has_parking_space BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN has_external_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance_percentage NUMERIC(5,2) DEFAULT 0;
ALTER TABLE employees ADD COLUMN native_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_energy_cost_kwh NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN quality_assurance_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_key_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN profile_image_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN cleaning_service_days VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN fitness_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fire_safety_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE departments ADD COLUMN maintenance_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_on_admin NUMERIC(10,2) DEFAULT 0;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_open_plan BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_cert VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_control_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_mentoring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_level_id INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_testing_percent INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN canteen_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN is_customer_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN expected_roi_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_commute_minutes INTEGER;
ALTER TABLE departments ADD COLUMN floor_area_sqm NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_high_risk BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN time_zone_offset_hours NUMERIC(4,1);
ALTER TABLE departments ADD COLUMN air_quality_index_limit INTEGER;
ALTER TABLE projects ADD COLUMN is_test_project BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN visitor_access_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_part_time BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN noise_level_limit INTEGER;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN storage_capacity_tb NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN internal_ranking INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN lighting_system_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_vetted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN primary_work_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN last_inspection_date DATE;
ALTER TABLE projects ADD COLUMN target_audience_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged_for_removal BOOLEAN DEFAULT FALSE