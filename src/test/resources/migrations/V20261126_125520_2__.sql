DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50)
);

INSERT INTO departments VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments VALUES (2, 'Sales', 250000, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 150000, 'Building C');
INSERT INTO departments VALUES (4, 'Marketing', 200000, 'Building D');
INSERT INTO departments VALUES (5, 'Support', 100000, 'Building E');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 90000, 'Lead Dev');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-02-01', 80000, 'Dev');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2022-03-01', 70000, 'Sales Lead');
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', 3, '2023-04-01', 60000, 'HR Specialist');
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', 4, '2023-05-01', 65000, 'Marketer');

INSERT INTO projects VALUES (1, 'Migration V1', 'Database update', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects VALUES (2, 'Sales Push', 'Q1 Sales drive', '2024-02-01', '2024-06-30', 2);
INSERT INTO projects VALUES (3, 'HR Portal', 'New employee portal', '2024-03-01', '2024-09-30', 3);

INSERT INTO tasks VALUES (1, 1, 'Schema Design', 1, 'Done', '2024-02-01');
INSERT INTO tasks VALUES (2, 1, 'Data Import', 2, 'Pending', '2024-03-01');
INSERT INTO tasks VALUES (3, 2, 'Cold Calling', 1, 'InProgress', '2024-04-01');
INSERT INTO tasks VALUES (4, 3, 'Auth Implementation', 1, 'Pending', '2024-05-01');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 101, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 102, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 103, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 104, 'Manager');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO staff_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT staff_role TO app_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN lead_department_id INTEGER;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_time_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN full_time BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_branch BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN management_level INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN tenure_years INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN printer_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level_id INTEGER;
ALTER TABLE tasks ADD COLUMN comment_count INTEGER;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(50);
ALTER TABLE projects ADD COLUMN status_updates_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN laptop_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags_list VARCHAR(255);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN linked_task_id INTEGER;
ALTER TABLE departments ADD COLUMN security_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN estimated_hours_required INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_connection_ip VARCHAR(50);
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN zone_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_goal VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_token_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN execution_order INTEGER;
ALTER TABLE departments ADD COLUMN lobby_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_zone_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN success_metrics VARCHAR(255);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN archive_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN owner_group_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(20);
ALTER TABLE projects ADD COLUMN impact_score INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN key_card_required BOOLEAN;
ALTER TABLE projects ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE projects ADD COLUMN closure_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE tasks ADD COLUMN task_summary TEXT;