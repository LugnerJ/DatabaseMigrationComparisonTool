DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_city VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    employment_type VARCHAR(50),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(200),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    performance_score INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    lead_employee_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER,
    project_code VARCHAR(20) UNIQUE,
    is_urgent BOOLEAN DEFAULT FALSE,
    external_reference VARCHAR(50),
    notes TEXT,
    archived_at TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_employee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    is_completed BOOLEAN DEFAULT FALSE,
    task_description TEXT,
    dependency_task_id INTEGER,
    completion_percentage INTEGER,
    created_by VARCHAR(100),
    last_updated_by VARCHAR(100)
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG01', 500000, 'Berlin');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Human Resources', 'HR01', 100000, 'Munich');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT01', 250000, 'Hamburg');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SLS01', 300000, 'Frankfurt');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Research', 'RSH01', 750000, 'Stuttgart');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 72000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-10', 60000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-09-01', 65000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Edward', 'Norton', 'edward@company.com', 5, '2018-11-12', 90000, 'Researcher');

INSERT INTO projects (title, description, status, project_code, department_id) VALUES ('Cloud Migration', 'Move servers to AWS', 'In Progress', 'PRJ-CLOUD-01', 1);
INSERT INTO projects (title, description, status, project_code, department_id) VALUES ('New Hiring Portal', 'Recruitment tool update', 'Planning', 'PRJ-HR-02', 2);
INSERT INTO projects (title, description, status, project_code, department_id) VALUES ('Brand Refresh', 'Update marketing assets', 'Active', 'PRJ-MKT-03', 3);
INSERT INTO projects (title, description, status, project_code, department_id) VALUES ('Global Sales Expansion', 'Enter new markets', 'Paused', 'PRJ-SLS-04', 4);
INSERT INTO projects (title, description, status, project_code, department_id) VALUES ('Quantum Computing Study', 'R&D project', 'Active', 'PRJ-RSH-05', 5);

INSERT INTO project_tasks (project_id, task_name, status, priority_level, assigned_employee_id) VALUES (1, 'Setup VPC', 'Active', 1, 1);
INSERT INTO project_tasks (project_id, task_name, status, priority_level, assigned_employee_id) VALUES (1, 'Migrate DB', 'Pending', 2, 2);
INSERT INTO project_tasks (project_id, task_name, status, priority_level, assigned_employee_id) VALUES (2, 'Design UX', 'Active', 3, 3);
INSERT INTO project_tasks (project_id, task_name, status, priority_level, assigned_employee_id) VALUES (3, 'Logo Redesign', 'Active', 2, 4);
INSERT INTO project_tasks (project_id, task_name, status, priority_level, assigned_employee_id) VALUES (5, 'Simulation A', 'Active', 1, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN working_hours_weekly INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN extra_skills TEXT;
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_rank INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN steering_committee_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN vendor_dependencies TEXT;
ALTER TABLE projects ADD COLUMN internal_visibility_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_open_source BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN infrastructure_cost_monthly NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN team_capacity_units INTEGER;
ALTER TABLE projects ADD COLUMN iteration_length_weeks INTEGER;
ALTER TABLE projects ADD COLUMN agile_framework_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN working_days_schedule VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_access_key_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN color_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_externally_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN total_headcount_budget INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_start_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN actual_end_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tech_stack_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_on_critical_path BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN work_log_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable_task BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN external_client_note TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_week_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_postponed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN automated_testing_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN performance_impact_notes TEXT