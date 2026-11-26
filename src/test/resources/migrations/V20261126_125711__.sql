DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_name VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000.00);
INSERT INTO projects (project_id, owner_id, title, description, start_date, budget_allocated, status) VALUES (5001, 101, 'Cloud Migration', 'Migrate servers to cloud', '2023-05-01', 100000.00, 'In Progress');
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned) VALUES (1, 5001, 101, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role_assigned) VALUES (2, 5001, 102, 'Developer');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, due_date, details) VALUES (9001, 5001, 102, 'Database Schema Setup', 1, '2023-06-01 17:00:00', 'Initial schema creation for production environment');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, priority, due_date, details) VALUES (9002, 5001, 101, 'Review PR', 2, '2023-06-05 12:00:00', 'Code review for migration scripts');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_effort_days INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(255);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_link TEXT;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set_array_text TEXT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating_index INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN post_mortem_report TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE departments ADD COLUMN waste_management_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_plan_enrollment_date DATE;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN solar_power_capacity_mw NUMERIC(10,2);
ALTER TABLE employees ADD COLUMN company_car_registration VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE departments ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_evacuation_route VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_handbook_version_read VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_server_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path_text TEXT;
ALTER TABLE departments ADD COLUMN energy_provider_contract_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN yearly_performance_bonus NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN backup_frequency_minutes INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN canteen_allowance_monthly NUMERIC(8,2);
ALTER TABLE projects ADD COLUMN external_audit_reference_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id VARCHAR(50)