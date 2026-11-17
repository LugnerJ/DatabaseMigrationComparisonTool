DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS service_app;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    base_salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    client_name VARCHAR(255),
    region VARCHAR(100),
    notes TEXT
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    tags TEXT[],
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    allocation_percentage INTEGER,
    assigned_by_admin BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO departments (dept_name, dept_code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_name, dept_code, budget_limit) VALUES ('Human Resources', 'HR', 150000.00);
INSERT INTO departments (dept_name, dept_code, budget_limit) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (dept_name, dept_code, budget_limit) VALUES ('Finance', 'FIN', 300000.00);
INSERT INTO departments (dept_name, dept_code, budget_limit) VALUES ('Sales', 'SAL', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, base_salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, base_salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-03-22', 1, 105000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, base_salary) VALUES ('Alice', 'Brown', 'alice.b@corp.com', '2021-06-01', 2, 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, base_salary) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-11-10', 3, 82000.00);

INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'in-progress', 1);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Q4 Marketing Campaign', '2023-10-01', 'planned', 2);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Legacy System Cleanup', '2023-05-15', 'completed', 3);

INSERT INTO project_metadata (project_id, client_name, region, notes) VALUES (1, 'GlobalCorp', 'EMEA', 'Critical migration phase');
INSERT INTO project_metadata (project_id, client_name, region, notes) VALUES (2, 'RetailGroup', 'NA', 'Focus on digital outreach');

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Senior Developer');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Database Refactoring', 1, '2024-02-01', 40, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'API Documentation', 2, '2024-03-01', 20, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Ad Campaign Setup', 3, '2024-04-01', 15, 1);

INSERT INTO project_assignments (task_id, emp_id, allocation_percentage, assigned_by_admin) VALUES (1, 1, 100, TRUE);
INSERT INTO project_assignments (task_id, emp_id, allocation_percentage, assigned_by_admin) VALUES (2, 2, 80, TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(14, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN internal_priority INTEGER;
ALTER TABLE project_members ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN note_history TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_list INTEGER[];
ALTER TABLE project_assignments ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_metadata ADD COLUMN support_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_metadata ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN uptime_requirement_percent NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN time_off_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN compliance_ref_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN board_column VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN priority_adjustment NUMERIC(3, 1);
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(10);
ALTER TABLE employees ADD COLUMN portal_access_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN migration_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_metadata ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hours_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_product_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE project_members ADD COLUMN mentor_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN skill_set_text TEXT;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN dependency_graph_path TEXT;
ALTER TABLE project_members ADD COLUMN last_reviewed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN task_completion_rate NUMERIC(5, 2)