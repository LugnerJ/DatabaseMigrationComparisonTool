DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    internal_code CHAR(5)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    total_estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    completed BOOLEAN DEFAULT FALSE,
    severity_level INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('Engineering', 500000.00, 'New York', '2020-01-15', 'ENG01');
INSERT INTO departments (name, budget, location, established_date, internal_code) VALUES ('Marketing', 200000.00, 'San Francisco', '2021-03-22', 'MKT02');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-02-01', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', '2021-04-10', 65000.00, 2, 'Marketing Specialist');

INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, total_estimated_hours, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 2000, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, priority, manager_id, total_estimated_hours, status) VALUES ('Q3 Campaign', '2023-07-01', '2023-09-30', 2, 2, 500, 'Planning');

INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_assigned) VALUES (2, 2, 'Campaign Coordinator');

INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, severity_level) VALUES (1, 'Refactor Database Schema', 1, '2023-06-01', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, severity_level) VALUES (1, 'Write Documentation', 1, '2023-07-01', 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, severity_level) VALUES (2, 'Design Banners', 2, '2023-07-15', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, deadline, severity_level) VALUES (2, 'Update Social Media', 2, '2023-07-20', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_to_date NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN current_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN platform_tech VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN base_salary_currency VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN time_spent_mins INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance_date DATE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_members ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN local_tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(255);
ALTER TABLE project_members ADD COLUMN meeting_attendance_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE employees ADD COLUMN driver_license_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE project_members ADD COLUMN key_contributor BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_count INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_members ADD COLUMN system_role_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN validation_logic_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50)