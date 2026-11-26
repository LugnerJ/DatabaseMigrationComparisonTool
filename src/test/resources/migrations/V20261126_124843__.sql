DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255),
    budget NUMERIC(15, 2),
    location_code VARCHAR(50),
    created_at TIMESTAMP
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    department_id INTEGER,
    role_description TEXT,
    start_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER
);
CREATE TABLE project_metadata (
    metadata_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    tag_name VARCHAR(100),
    tag_value TEXT,
    last_updated TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_title VARCHAR(255),
    due_date DATE,
    assigned_to_id INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    assignment_date DATE,
    hours_allocated INTEGER
);
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE employees ADD COLUMN previous_company VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_wing VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN complexity_factor FLOAT;
ALTER TABLE projects ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_visibility_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_type VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_requirements_met BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id INTEGER;