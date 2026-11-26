DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_documents;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    hire_date DATE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name TEXT UNIQUE NOT NULL,
    location TEXT NOT NULL,
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status TEXT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT NOT NULL
);
CREATE TABLE project_documents (
    doc_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    content TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_documents TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON project_members TO auditor;
GRANT SELECT ON project_documents TO auditor;
GRANT SELECT ON project_tasks TO auditor;
INSERT INTO employees VALUES (1, 'Alice Smith', '2020-01-01', 'alice@example.com', TRUE);
INSERT INTO employees VALUES (2, 'Bob Jones', '2021-05-15', 'bob@example.com', TRUE);
INSERT INTO employees VALUES (3, 'Charlie Brown', '2022-02-20', 'charlie@example.com', TRUE);
INSERT INTO departments VALUES (10, 'Development', 'New York', 1);
INSERT INTO departments VALUES (20, 'Marketing', 'San Francisco', 2);
INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 10, 50000.00, 'In Progress');
INSERT INTO projects VALUES (101, 'Ad Campaign', '2023-06-01', '2023-09-01', 20, 15000.00, 'Planned');
INSERT INTO project_members VALUES (1, 100, 1, 'Lead Architect');
INSERT INTO project_members VALUES (2, 100, 3, 'Backend Developer');
INSERT INTO project_members VALUES (3, 101, 2, 'Marketing Lead');
INSERT INTO project_tasks VALUES (1, 100, 'Setup Infrastructure', 5, 1, '2023-02-01', TRUE, 'Basic cloud networking');
INSERT INTO project_tasks VALUES (2, 100, 'Database Schema', 4, 3, '2023-03-01', FALSE, 'Review PostgreSQL models');
INSERT INTO project_tasks VALUES (3, 101, 'Market Research', 3, 2, '2023-07-01', FALSE, 'Analyze user demographics');
INSERT INTO project_documents VALUES (1, 100, 'Architecture Specs', '2023-01-05 10:00:00', 'High level system diagram');
INSERT INTO project_documents VALUES (2, 101, 'Campaign Draft', '2023-06-05 14:30:00', 'Creative copy and layout');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_documents ADD COLUMN file_path TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE employees ALTER COLUMN full_name SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_documents ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN created_by_user TEXT;
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_documents ADD COLUMN author_id INTEGER;
ALTER TABLE departments ADD COLUMN sector_type TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_documents ADD COLUMN version_number INTEGER;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_documents ADD COLUMN doc_type TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN effort_level TEXT;
ALTER TABLE project_documents ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_documents ADD COLUMN storage_bucket TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE departments ADD COLUMN corporate_group TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_type TEXT;
ALTER TABLE project_documents ADD COLUMN mime_type TEXT;
ALTER TABLE projects ADD COLUMN language_support TEXT;
ALTER TABLE employees ADD COLUMN home_office_location TEXT;
ALTER TABLE departments ADD COLUMN division_name TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_task_id INTEGER;
ALTER TABLE project_documents ADD COLUMN last_updated_by_id INTEGER;
ALTER TABLE projects ADD COLUMN partner_vendor TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE project_documents ADD COLUMN sensitivity_level TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status TEXT;
ALTER TABLE employees ADD COLUMN personal_web_url TEXT;
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE project_tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE project_documents ADD COLUMN archival_date DATE;
ALTER TABLE projects ADD COLUMN market_segment TEXT;
ALTER TABLE employees ADD COLUMN tax_id_masked TEXT;
ALTER TABLE departments ADD COLUMN budget_currency TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_documents ADD COLUMN checksum TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE employees ADD COLUMN payroll_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_json TEXT;
ALTER TABLE project_documents ADD COLUMN encryption_algorithm TEXT;
ALTER TABLE projects ADD COLUMN sustainability_goals TEXT;
ALTER TABLE employees ADD COLUMN office_seat_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_website_url TEXT;
ALTER TABLE project_tasks ADD COLUMN client_feedback TEXT;
ALTER TABLE project_documents ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_info TEXT;
ALTER TABLE employees ADD COLUMN education_degree TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE project_tasks ADD COLUMN skill_requirements TEXT;
ALTER TABLE project_documents ADD COLUMN related_project_ids TEXT;
ALTER TABLE projects ADD COLUMN contingency_plan_text TEXT;
ALTER TABLE employees ADD COLUMN contract_type TEXT;
ALTER TABLE departments ADD COLUMN access_control_policy TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_documents ADD COLUMN approval_workflow_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider_code TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN supply_chain_code TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_variance_pct NUMERIC(5,2);
ALTER TABLE project_documents ADD COLUMN document_origin_code TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard_code TEXT;
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE departments ADD COLUMN global_dept_code TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_documents ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN uptime_sla_percent NUMERIC(5,2);