DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS worker_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Research', 750000.00, 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 1, 80000, '2020-01-01');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', 1, 85000, '2020-02-01');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, status) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 'Active');

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO worker_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN sensitivity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_members ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_members ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN iso_country_code VARCHAR(2);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_history_log TEXT;
ALTER TABLE project_tasks ADD COLUMN archieved_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_log TEXT;
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN revocation_reason TEXT;
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN working_hours_logged NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(10,2);
ALTER TABLE project_members ADD COLUMN remote_work_permitted BOOLEAN;
ALTER TABLE project_members ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN department_head_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN folder_path VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN attachment_exists BOOLEAN;
ALTER TABLE task_comments ADD COLUMN file_reference_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN;
ALTER TABLE project_members ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN;
ALTER TABLE task_comments ADD COLUMN approved_by_id INTEGER;
ALTER TABLE task_comments ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_factor NUMERIC(4,2);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE project_assignments ADD COLUMN location_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN office_id INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN vendor_contact_list TEXT;
ALTER TABLE departments ADD COLUMN support_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_weighting NUMERIC(3,2)