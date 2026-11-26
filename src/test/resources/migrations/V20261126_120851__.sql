DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS dev_user;
DROP ROLE IF EXISTS mgr_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP
);

CREATE ROLE developer_role;
CREATE ROLE manager_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER mgr_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT developer_role TO dev_user;
GRANT manager_role TO mgr_user;

GRANT SELECT, INSERT, UPDATE ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 5000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 1000000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Tokyo', 2500000);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Robert', 'Brown', 'robert.brown@corp.com', 2, 60000);

INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Alpha', '2023-01-01', '2024-01-01', 'Completed', 1);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Beta', '2024-02-01', '2025-02-01', 'Active', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Lead');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) VALUES (1, 'Design DB Schema', 1, 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) VALUES (1, 'Setup CI/CD', 2, 2, '2023-04-01');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, due_date) VALUES (2, 'Initial Research', 1, 2, '2024-03-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN skype_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_experience_years INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE projects ADD COLUMN tag_labels TEXT[];
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_identified TEXT;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance_pct NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_url TEXT;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN billing_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN infrastructure_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN medical_condition_notes TEXT;
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_suite_id INTEGER;
ALTER TABLE projects ADD COLUMN archivation_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE projects ADD COLUMN migration_ref_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bio_text TEXT;
ALTER TABLE departments ADD COLUMN profit_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN quality_rating NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN integration_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feature_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_cost NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN home_office_address TEXT;
ALTER TABLE departments ADD COLUMN legacy_system_ref VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN checklist_data TEXT;
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN organizational_unit_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_agreement_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN project_management_methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_run_id INTEGER;
ALTER TABLE projects ADD COLUMN public_facing_site_url TEXT;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN project_health_indicator VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN geo_region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN escalation_path_id INTEGER;
ALTER TABLE projects ADD COLUMN dependency_matrix_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN resource_sharing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN implementation_date DATE;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE employees ADD COLUMN payroll_bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN risk_appetite_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_reference_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN employee_handbook_version VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN closure_reason VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_wiki_page_url TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_category_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(50)