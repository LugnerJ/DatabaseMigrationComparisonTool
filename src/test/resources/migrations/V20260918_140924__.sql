DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_score INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2) DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('HR', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 6);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 4);

INSERT INTO projects (project_code, project_name, start_date, status, priority_score) VALUES ('P001', 'Cloud Migration', '2023-01-01', 'active', 10);
INSERT INTO projects (project_code, project_name, start_date, status, priority_score) VALUES ('P002', 'Data Warehouse', '2023-02-01', 'active', 8);

INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Refactor Auth', 'Cleanup legacy auth modules', 1, 40.0);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Update API', 'Endpoints for v2', 2, 20.0);
INSERT INTO tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (2, 'Schema Design', 'Define table structures', 2, 15.0);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 2, 'Architect');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started working on auth module');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good, please finalize by Friday');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'API changes are ready for review');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN compliance_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN git_branch VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE employees ADD COLUMN full_time_equivalent NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN offboarding_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE tasks ADD COLUMN test_coverage_pct NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE projects ADD COLUMN phase_description TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN unit_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_qa_hours NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN;
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN kanban_column VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_pay_rate NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_req VARCHAR(50);
ALTER TABLE projects ADD COLUMN auto_close_tasks BOOLEAN;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN iso_country_code VARCHAR(2);
ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE employees ADD COLUMN social_security_mask VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN log_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN work_shift_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_cost_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN last_modified_by INTEGER;
ALTER TABLE projects ADD COLUMN launch_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_device_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_justification TEXT;
ALTER TABLE tasks ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(255)