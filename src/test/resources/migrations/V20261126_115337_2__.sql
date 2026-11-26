DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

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
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(20),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT ON departments TO project_manager_user;

GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 92000, 1);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', '2021-06-01', 70000, 2);

INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 'High', 'in-progress');
INSERT INTO projects VALUES (2, 'Cloud Transition', '2023-05-01', '2024-05-01', 'Medium', 'planned');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead Developer', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 1, 102, 'Architect', CURRENT_TIMESTAMP);

INSERT INTO project_tasks VALUES (1, 1, 'Setup environment', 101, '2023-02-01', TRUE);
INSERT INTO project_tasks VALUES (2, 1, 'Refactor schema', 102, '2023-03-01', FALSE);
INSERT INTO project_tasks VALUES (3, 1, 'Performance tuning', 101, '2023-04-01', FALSE);

INSERT INTO project_tasks VALUES (4, 2, 'Analyze costs', 103, '2023-06-01', FALSE);
INSERT INTO project_tasks VALUES (5, 2, 'Vendor selection', 103, '2023-07-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN grade_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contact_pref VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN logs_link VARCHAR(255);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN onboarding_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN employment_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id)