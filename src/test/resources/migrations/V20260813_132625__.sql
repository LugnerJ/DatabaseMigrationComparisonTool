DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    comments TEXT
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT ON projects TO auditor;
GRANT SELECT ON project_tasks TO auditor;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Sales', 'Building B', 250000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2020-01-15');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, hire_date) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00, '2019-05-22');
INSERT INTO projects (project_id, dept_id, title, description, start_date, status) VALUES (1001, 1, 'Migration V1', 'System migration to Postgres 16', '2023-01-01', 'ACTIVE');
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_name, estimated_hours) VALUES (5001, 1001, 101, 'Schema Design', 40);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_name, estimated_hours) VALUES (5002, 1001, 102, 'Data Migration', 80);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room_number INTEGER;
ALTER TABLE employees ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_code INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_dependency_ids INTEGER[];
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN benefits_package VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN access_control_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact_person VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE departments ADD COLUMN backup_site_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE departments ADD COLUMN carbon_emission_target NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN qa_signature_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN software_dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN version_control_ref VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_access_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_assignment VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN vision_coverage_optin BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN union_representative_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN parking_zone_assignment VARCHAR(20);
ALTER TABLE departments ADD COLUMN breakroom_capacity INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_training_date DATE;
ALTER TABLE project_tasks ADD COLUMN testing_iterations_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN regulatory_compliance_checklist TEXT;
ALTER TABLE project_tasks ADD COLUMN patch_version_required VARCHAR(20);