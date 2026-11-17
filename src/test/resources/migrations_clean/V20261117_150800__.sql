DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(20)
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    milestones_count INTEGER,
    documentation_url VARCHAR(500),
    last_audit_date TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    assigned_role VARCHAR(50),
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description VARCHAR(500),
    assigned_to INTEGER REFERENCES employee_records(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours NUMERIC(5, 2)
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_records TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employee_records TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_details TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employee_records ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employee_records ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_records ADD COLUMN birth_date DATE;
ALTER TABLE employee_records ADD COLUMN termination_date DATE;
ALTER TABLE employee_records ADD COLUMN performance_rating INTEGER;
ALTER TABLE employee_records ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN certification_id VARCHAR(100);

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN final_delivery_deadline DATE;

ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN external_resource_link VARCHAR(500);

ALTER TABLE departments ADD COLUMN department_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_head VARCHAR(255);
ALTER TABLE departments ADD COLUMN support_line_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN energy_usage_metric NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN compliance_status BOOLEAN;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN public_facing_site VARCHAR(500);