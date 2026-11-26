DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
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
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20) DEFAULT 'medium'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Sales', 'Berlin', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, 85000, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, '2019-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, 75000, '2021-06-10');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'high');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (5002, 'Website Redesign', '2023-02-15', '2023-08-30', 'medium');

INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (10001, 5001, 'Infrastructure audit', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (10002, 5001, 'Data migration planning', FALSE, 120);
INSERT INTO project_tasks (task_id, project_id, task_description, is_completed, estimated_hours) VALUES (10003, 5002, 'UI/UX Wireframes', FALSE, 60);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (9001, 101, 5001, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (9002, 102, 5001, 'DevOps Engineer', '2023-01-06');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assigned_date) VALUES (9003, 103, 5002, 'Graphic Designer', '2023-02-20');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN start_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(30);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN note_history TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN deadline_alert BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_consumption INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN log_entry_count INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN task_load_index INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN commute_distance INTEGER;
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN external_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN remote_access BOOLEAN;
ALTER TABLE departments ADD COLUMN occupancy_limit INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE project_assignments ADD COLUMN device_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN climate_impact VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE departments ADD COLUMN emergency_contact_no VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN audit_date DATE;
ALTER TABLE projects ADD COLUMN reference_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN climate_control_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN asset_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN review_cycle VARCHAR(20);
ALTER TABLE departments ADD COLUMN total_desk_count INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_policy VARCHAR(50);
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN ventilation_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN delivery_channel VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN buffer_time INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_expiry DATE;
ALTER TABLE departments ADD COLUMN lighting_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN system_origin VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_priority INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_clearance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN internal_id_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN sprinkler_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN batch_id VARCHAR(50)