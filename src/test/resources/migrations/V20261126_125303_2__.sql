DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    performance_score INTEGER,
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_effort INTEGER,
    actual_effort INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 85000, '2020-01-15', 1, 9, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', 75000, '2021-03-22', 1, 8, FALSE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 60000, '2022-05-10', 2, 7, FALSE);

INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'in-progress', 1);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-02-01', '2023-08-30', 2, 'planned', 2);

INSERT INTO project_members VALUES (1001, 501, 101, 'Lead', '2023-01-01', 40);
INSERT INTO project_members VALUES (1002, 501, 102, 'Support', '2023-01-05', 20);
INSERT INTO project_members VALUES (1003, 502, 103, 'Specialist', '2023-02-01', 30);

INSERT INTO project_tasks VALUES (9001, 501, 101, 'Architecture Design', '2023-03-01', TRUE, 40, 45);
INSERT INTO project_tasks VALUES (9002, 501, 102, 'Data Cleaning', '2023-04-01', FALSE, 80, 20);
INSERT INTO project_tasks VALUES (9003, 502, 103, 'Social Media Campaign', '2023-05-01', FALSE, 100, 10);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot VARCHAR(10);
ALTER TABLE employees ADD COLUMN medical_condition_notes TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN external_funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE projects ADD COLUMN data_retention_policy VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN regional_manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN total_square_footage INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_network_segment VARCHAR(20);
ALTER TABLE departments ADD COLUMN union_rep_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN safety_audit_date DATE;
ALTER TABLE departments ADD COLUMN annual_cleaning_cost NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN ventilation_system_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN software_version_requirement VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_spec_requirement TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN time_spent_in_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN billing_category VARCHAR(50)