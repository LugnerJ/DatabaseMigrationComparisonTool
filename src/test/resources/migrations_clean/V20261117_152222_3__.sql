DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'NYC', 500000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'LA', 250000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Human Resources', 'CHI', 100000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Sales', 'SEA', 300000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Operations', 'AUS', 450000);

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 85000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 75000, 'HR Coordinator');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Diana', 'Evans', 'diana@company.com', 92000, 'Sales Manager');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Evan', 'White', 'evan@company.com', 88000, 'Operations Analyst');

INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Cloud Migration', 1, '2023-01-10', 'In Progress');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Global Branding', 2, '2023-02-15', 'Planning');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Employee Portal', 3, '2023-03-01', 'Active');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Quarterly Revenue', 4, '2023-04-10', 'Completed');
INSERT INTO projects (project_name, department_id, start_date, status) VALUES ('Workflow Optimization', 5, '2023-05-05', 'In Progress');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_notes) VALUES (1, 'Server Setup', 40, 35, 'Initial AWS configuration');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_notes) VALUES (1, 'Data Migration', 120, 110, 'Migrate DB to RDS');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_notes) VALUES (2, 'Market Research', 60, 55, 'Competitor analysis');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_notes) VALUES (3, 'Payroll Module', 80, 85, 'Update tax calculations');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, task_notes) VALUES (4, 'Revenue Report', 20, 18, 'Q1 analysis');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN total_budget INTEGER;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN strategic_importance INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tech_stack TEXT;
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN accessibility_needs TEXT;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN janitorial_service_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE projects ADD COLUMN executive_sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN testing_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_window VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_plan TEXT;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN cafeteria_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN log_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_work_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN reception_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocking_issues TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN mail_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN code_coverage_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN build_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN support_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN security_scan_result VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN license_check_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN create_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN row_version_id UUID DEFAULT gen_random_uuid();