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
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 200000.00, 'LA');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000.00, 'CHI');
INSERT INTO departments (department_name, budget, location_code) VALUES ('HR', 100000.00, 'SEA');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Finance', 250000.00, 'HOU');

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', '2019-11-05', 78000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.b@corp.com', '2022-06-10', 65000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', '2023-01-20', 70000.00);

INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Cloud Migration', '2023-09-01', 1, 'in-progress');
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Global Branding', '2023-10-15', 2, 'planned');
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Q4 Sales Drive', '2023-11-01', 3, 'planned');

INSERT INTO project_tasks (project_id, task_description, priority, due_date, assigned_to) VALUES (1, 'Architect Infrastructure', 1, '2023-12-01', 1);
INSERT INTO project_tasks (project_id, task_description, priority, due_date, assigned_to) VALUES (1, 'Database Migration', 2, '2024-01-15', 2);
INSERT INTO project_tasks (project_id, task_description, priority, due_date, assigned_to) VALUES (2, 'Social Media Campaign', 1, '2023-12-20', 3);
INSERT INTO project_tasks (project_id, task_description, priority, due_date, assigned_to) VALUES (3, 'Lead Outreach', 2, '2023-12-30', 4);
INSERT INTO project_tasks (project_id, task_description, priority, due_date, assigned_to) VALUES (3, 'Pipeline Analysis', 3, '2024-01-05', 5);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Dev');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 4, 'Sales Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN target_budget NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);

UPDATE employees SET department_id = 1 WHERE employee_id IN (1, 2);
UPDATE employees SET department_id = 2 WHERE employee_id = 3;
UPDATE employees SET department_id = 3 WHERE employee_id IN (4, 5);

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 3 WHERE department_id = 2;
UPDATE departments SET manager_id = 4 WHERE department_id = 3;

UPDATE projects SET project_manager_id = 1 WHERE project_id = 1;
UPDATE projects SET project_manager_id = 3 WHERE project_id = 2;
UPDATE projects SET project_manager_id = 4 WHERE project_id = 3;

UPDATE project_tasks SET estimated_hours = 160, actual_hours = 0 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 0 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 0 WHERE project_id = 3;

ALTER TABLE employees RENAME COLUMN office_building TO work_location;
ALTER TABLE projects RENAME COLUMN target_budget TO allocation;

UPDATE employees SET phone_number = '555-0101', job_title = 'Senior Developer' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', job_title = 'DBA' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', job_title = 'Marketing Specialist' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104', job_title = 'Sales Rep' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105', job_title = 'Data Analyst' WHERE employee_id = 5;

UPDATE departments SET location_code = 'HQ-NYC' WHERE location_code = 'NYC';
UPDATE departments SET location_code = 'HQ-LA' WHERE location_code = 'LA';
UPDATE departments SET location_code = 'HQ-CHI' WHERE location_code = 'CHI';

ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'pending';
UPDATE project_tasks SET status = 'in-progress' WHERE priority = 1;
UPDATE project_tasks SET status = 'backlog' WHERE priority > 1;

ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20) DEFAULT 'full-time';
UPDATE employees SET employment_type = 'contract' WHERE employee_id = 5;

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10) DEFAULT 'medium';
UPDATE projects SET priority_level = 'high' WHERE status = 'in-progress';

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
UPDATE departments SET region = 'North' WHERE department_id = 1;
UPDATE departments SET region = 'West' WHERE department_id = 2;
UPDATE departments SET region = 'Midwest' WHERE department_id = 3;

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 40;
UPDATE project_members SET hours_allocated = 20 WHERE role = 'Analyst';

ALTER TABLE projects ADD COLUMN currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE employees ADD COLUMN currency VARCHAR(5) DEFAULT 'USD';

ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
UPDATE project_tasks SET complexity_score = 9 WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN description TEXT;
UPDATE projects SET description = 'Full cloud migration for primary data center' WHERE project_id = 1;
UPDATE projects SET description = 'Global rebranding exercise' WHERE project_id = 2;
UPDATE projects SET description = 'End of year sales push' WHERE project_id = 3;

ALTER TABLE employees ADD COLUMN last_review_date DATE;
UPDATE employees SET last_review_date = '2023-01-01';

ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET is_billable = FALSE WHERE task_id = 5;

ALTER TABLE project_members ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;

ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
UPDATE employees SET clearance_level = 5 WHERE employee_id = 1;

ALTER TABLE departments ADD COLUMN profit_center_code VARCHAR(20);
UPDATE departments SET profit_center_code = 'PC-001' WHERE department_id = 1;

ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);

ALTER TABLE employees ADD COLUMN skills TEXT;
UPDATE employees SET skills = 'SQL, Python, AWS' WHERE employee_id = 1;
UPDATE employees SET skills = 'PostgreSQL, Backup, Recovery' WHERE employee_id = 2;

ALTER TABLE projects ADD COLUMN external_partner VARCHAR(255);
UPDATE projects SET external_partner = 'CloudCorp Inc' WHERE project_id = 1;

ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);

ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
UPDATE projects SET risk_score = 2 WHERE project_id = 1;

ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
UPDATE departments SET operating_hours = '9AM-5PM' WHERE department_id = 1;

ALTER TABLE project_tasks ADD COLUMN blockers TEXT;

ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);

ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
UPDATE projects SET tags = 'cloud, infrastructure' WHERE project_id = 1;

ALTER TABLE departments ADD COLUMN head_count_limit INTEGER DEFAULT 50;

ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);

ALTER TABLE projects ADD COLUMN milestones VARCHAR(500);

ALTER TABLE departments ADD COLUMN cost_center_owner VARCHAR(100);
UPDATE departments SET cost_center_owner = 'Jane Smith' WHERE department_id = 1;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);

ALTER TABLE projects ADD COLUMN review_interval_days INTEGER DEFAULT 30;

ALTER TABLE departments ADD COLUMN mission_statement TEXT;

ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);

ALTER TABLE projects ADD COLUMN project_charter_link VARCHAR(500);

ALTER TABLE departments ADD COLUMN established_date DATE;
UPDATE departments SET established_date = '2010-01-01' WHERE department_id = 1;

ALTER TABLE project_tasks ADD COLUMN approval_manager_id INTEGER REFERENCES employees(employee_id);
UPDATE project_tasks SET approval_manager_id = 1 WHERE project_id = 1;

ALTER TABLE employees ADD COLUMN internal_rank INTEGER DEFAULT 10;

ALTER TABLE projects ADD COLUMN stakeholders TEXT;

ALTER TABLE departments ADD COLUMN sub_department_count INTEGER DEFAULT 0;

ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER DEFAULT 0;

ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);

ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20) DEFAULT 'active';

ALTER TABLE departments ADD COLUMN building_access_level INTEGER DEFAULT 1;

ALTER TABLE project_tasks ADD COLUMN automated_task BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;

ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
UPDATE projects SET deployment_environment = 'Production' WHERE project_id = 1;

ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(50);
UPDATE departments SET compliance_standard = 'ISO-27001' WHERE department_id = 1;

ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;

ALTER TABLE employees ADD COLUMN probation_end_date DATE;

ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER DEFAULT 14;

ALTER TABLE departments ADD COLUMN vendor_contact_email VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(255);

ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);

ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);

ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);

ALTER TABLE departments ADD COLUMN floor_number INTEGER;
UPDATE departments SET floor_number = 3 WHERE department_id = 1;

ALTER TABLE project_tasks ADD COLUMN ticket_reference_id VARCHAR(50);

ALTER TABLE employees ADD COLUMN travel_allowance_yn BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
UPDATE projects SET project_phase = 'Execution' WHERE project_id = 1;

ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN review_notes TEXT;

ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);

ALTER TABLE departments ADD COLUMN backup_manager_id INTEGER REFERENCES employees(employee_id);

ALTER TABLE project_tasks ADD COLUMN time_zone_offset VARCHAR(10);

ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN board_approval_required BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;

ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);

ALTER TABLE projects ADD COLUMN success_metrics TEXT;

ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER DEFAULT 12;

ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER DEFAULT 0;

ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);

ALTER TABLE projects ADD COLUMN knowledge_base_url VARCHAR(500);

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);

ALTER TABLE project_tasks ADD COLUMN log_entry_count INTEGER DEFAULT 0;

ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(20);
UPDATE employees SET payroll_frequency = 'Monthly' WHERE employee_id = 1;

ALTER TABLE projects ADD COLUMN feedback_loop_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE departments ADD COLUMN procurement_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN auto_close_after_days INTEGER DEFAULT 0;

ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);

ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER DEFAULT 0;

ALTER TABLE departments ADD COLUMN utility_cost_center_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN validation_logic_code VARCHAR(50);

ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN client_representative_contact VARCHAR(255);

ALTER TABLE departments ADD COLUMN storage_capacity_gb INTEGER DEFAULT 1024;

ALTER TABLE project_tasks ADD COLUMN storage_bucket_name VARCHAR(255);

ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN delivery_lead_time_days INTEGER DEFAULT 0;

ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;

ALTER TABLE employees ADD COLUMN background_check_passed BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN final_evaluation_completed BOOLEAN DEFAULT FALSE;

ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20);

ALTER TABLE employees ADD COLUMN wellness_program_enrolled BOOLEAN DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;

ALTER TABLE departments ADD COLUMN internal_directory_path VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN last_modified_by_id INTEGER REFERENCES employees(employee_id)