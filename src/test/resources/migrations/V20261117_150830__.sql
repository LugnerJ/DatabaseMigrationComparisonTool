DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    estimated_hours INT,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    employee_id INT REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user_alpha;

GRANT SELECT ON employees TO dev_user_beta;
GRANT SELECT ON departments TO dev_user_beta;
GRANT SELECT ON projects TO dev_user_beta;
GRANT SELECT ON tasks TO dev_user_beta;
GRANT SELECT ON task_assignments TO dev_user_beta;
GRANT SELECT ON project_members TO dev_user_beta;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN primary_contact_id INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;

ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN status_history TEXT;
ALTER TABLE tasks ADD COLUMN actual_hours_spent INT;
ALTER TABLE tasks ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN qa_approver_id INT;
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_number INT;
ALTER TABLE tasks ADD COLUMN epic_id INT;

ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN has_remote_workers BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor_number INT;
ALTER TABLE departments ADD COLUMN conference_room_count INT;
ALTER TABLE departments ADD COLUMN requires_weekly_meeting BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN dept_email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN business_unit_id INT;
ALTER TABLE departments ADD COLUMN established_year INT;

ALTER TABLE task_assignments ADD COLUMN workload_allocation INT;
ALTER TABLE task_assignments ADD COLUMN performance_rating INT;
ALTER TABLE task_assignments ADD COLUMN is_primary_owner BOOLEAN DEFAULT TRUE;
ALTER TABLE task_assignments ADD COLUMN comments_on_task TEXT;
ALTER TABLE task_assignments ADD COLUMN hours_logged_this_week INT;
ALTER TABLE task_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN last_status_update TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_assignments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN overtime_hours INT;
ALTER TABLE task_assignments ADD COLUMN external_ticket_id VARCHAR(100);