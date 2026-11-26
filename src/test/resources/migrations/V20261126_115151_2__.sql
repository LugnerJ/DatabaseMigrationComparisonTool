DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(100),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 72000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO project_milestones (milestone_id, project_id, title, deadline, is_completed) VALUES (1, 1, 'Database Prep', '2023-06-01', TRUE);
INSERT INTO project_tasks (task_id, milestone_id, task_description, assigned_to, due_date) VALUES (1, 1, 'Schema Design', 101, '2023-05-01');
INSERT INTO project_tasks (task_id, milestone_id, task_description, assigned_to, due_date) VALUES (2, 1, 'Data Backup', 102, '2023-05-15');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1, 101, 'Design approved by lead.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Lead Architect', 160);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_milestones ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_checked TIMESTAMP;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN final_report_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_owner INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN document_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN revenue_goal NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE departments ADD COLUMN external_vendor_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN resolution_date DATE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(64);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN floor_area_sqft INTEGER;
ALTER TABLE project_milestones ADD COLUMN revision_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN sign_off_date DATE;
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN parking_available BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN phase_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN wiki_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN compliance_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_diagram_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN security_access_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN approval_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE employees ADD COLUMN work_from_home_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN migration_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN contingency_fund NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN migration_target VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_guard_station VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN escalation_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN production_ready_date DATE;
ALTER TABLE departments ADD COLUMN network_subnet_id VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_points INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50)