DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER DEFAULT 1,
    office_location VARCHAR(200)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    complexity_score INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    allocated_percentage INTEGER,
    PRIMARY KEY (employee_id, project_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-05-15');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration', 50000.00, 'active');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Refactor schema', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Update indexes', 2, 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Working on b-tree optimizations');
INSERT INTO project_assignments (employee_id, project_id, role_description, allocated_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (employee_id, project_id, role_description, allocated_percentage) VALUES (2, 1, 'Support', 50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN implementation_notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN language_fluency VARCHAR(255);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN automated_test_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_account_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE tasks ADD COLUMN architectural_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN refactor_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN customer_support_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN data_migration_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN rollback_plan_exists BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE departments ADD COLUMN primary_software_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN expected_roi_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_external_vendor_task BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN branding_guidelines_url TEXT;
ALTER TABLE tasks ADD COLUMN is_high_availability_task BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN performance_budget_ms INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN performance_test_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN regression_suite_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE departments ADD COLUMN office_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN project_wiki_url TEXT;
ALTER TABLE tasks ADD COLUMN security_audit_score INTEGER;
ALTER TABLE tasks ADD COLUMN developer_assigned_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN payroll_cycle VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_filing_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level_required INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_service_days VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN end_of_life_strategy TEXT;
ALTER TABLE tasks ADD COLUMN accessibility_compliance_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN user_impact_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN assigned_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN air_conditioning_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN main_contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN total_man_days_planned INTEGER;
ALTER TABLE projects ADD COLUMN total_man_days_actual INTEGER;
ALTER TABLE tasks ADD COLUMN testing_coverage_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN last_deployment_date TIMESTAMP;