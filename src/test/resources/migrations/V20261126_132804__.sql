DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    established_date DATE DEFAULT CURRENT_DATE,
    head_of_department VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned',
    total_budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_role VARCHAR(50),
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, name, location, budget, head_of_department) VALUES (1, 'Engineering', 'Building A', 5000000.00, 'Alice Smith');
INSERT INTO departments (dept_id, name, location, budget, head_of_department) VALUES (2, 'Human Resources', 'Building B', 1000000.00, 'Bob Jones');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'Charlie', 'Brown', 'charlie.b@company.com', '2020-01-15', 95000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Diana', 'Prince', 'diana.p@company.com', '2021-03-22', 88000.00, 1, 'Systems Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Edward', 'Norton', 'edward.n@company.com', '2019-11-05', 75000.00, 2, 'HR Specialist');

INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, status, total_budget) VALUES (1, 'Cloud Migration', '2023-05-01', 101, 'in-progress', 250000.00);
INSERT INTO projects (project_id, project_name, start_date, lead_emp_id, status, total_budget) VALUES (2, 'Internal Portal', '2023-06-15', 102, 'planning', 150000.00);

INSERT INTO project_members (project_id, emp_id, assigned_role) VALUES (1, 101, 'Project Lead');
INSERT INTO project_members (project_id, emp_id, assigned_role) VALUES (1, 102, 'Developer');
INSERT INTO project_members (project_id, emp_id, assigned_role) VALUES (2, 102, 'Lead');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, due_date, complexity_score, estimated_hours) VALUES (1, 1, 'Setup AWS environment', 'Initial infrastructure provision', 1, 101, '2023-06-01', 8, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, due_date, complexity_score, estimated_hours) VALUES (2, 1, 'Database migration', 'Move legacy data to RDS', 1, 102, '2023-07-01', 9, 80);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, assigned_to, due_date, complexity_score, estimated_hours) VALUES (3, 2, 'Design UI mockups', 'Create wireframes for portal', 2, 102, '2023-08-01', 5, 30);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20) DEFAULT 'Low';
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_branch BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE projects ADD COLUMN total_man_days INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5,2) DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_variance NUMERIC(5,2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN external_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score NUMERIC(3,2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN supply_chain_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN signoff_user_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN project_access_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(30);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cleaning_crew_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN user_pref_theme VARCHAR(20);
ALTER TABLE projects ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE departments ADD COLUMN environmental_impact_score NUMERIC(4,2);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN phase_id VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN storage_limit_gb NUMERIC(8,2);
ALTER TABLE employees ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN dashboard_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE departments ADD COLUMN networking_gear_count INTEGER;
ALTER TABLE employees ADD COLUMN bio_data TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);