DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    notes TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    hours_estimated INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocation_percentage INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO analyst_user;
GRANT SELECT ON TABLE employees TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_milestones TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;
GRANT SELECT ON TABLE project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'Active');
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary, status) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-07-10', 75000, 'Active');

INSERT INTO projects (project_name, manager_id, start_date, end_date, priority, notes) VALUES ('Alpha System Upgrade', 1, '2023-01-01', '2023-12-31', 1, 'Critical system overhaul');
INSERT INTO projects (project_name, manager_id, start_date, end_date, priority, notes) VALUES ('Market Outreach', 3, '2023-06-01', '2023-11-30', 2, 'Regional campaign');

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Requirements Gathering', '2023-02-28', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Development Phase', '2023-08-31', FALSE);

INSERT INTO project_tasks (milestone_id, task_description, assigned_to, hours_estimated, status) VALUES (1, 'Interview Stakeholders', 1, 40, 'Completed');
INSERT INTO project_tasks (milestone_id, task_description, assigned_to, hours_estimated, status) VALUES (2, 'Database Schema Design', 2, 80, 'In Progress');

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 1, 'Project Manager', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (1, 2, 'Senior Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage) VALUES (2, 3, 'Campaign Lead', 50);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_index INTEGER;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN director_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(200);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE project_milestones ADD COLUMN kpi_metric VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN branch_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN artifact_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN final_report_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tag_labels VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE projects ADD COLUMN document_repository VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN verification_date DATE;
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN facilities_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN stakeholder_signoff BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_review_required BOOLEAN;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN public_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN primary_skill_tag VARCHAR(100);
ALTER TABLE departments ADD COLUMN environmental_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement_days INTEGER;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_milestones ADD COLUMN secondary_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN tax_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN budget_variance NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN issue_severity VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_balance_hours NUMERIC(6,2);
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN compensation_band VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN primary_objective VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_cost_impact NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN onboarding_completed_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN review_frequency_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50)