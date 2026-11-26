DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date DATE,
    hours_allocated INTEGER,
    remarks TEXT
);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 150000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00, TRUE, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 75000.00, TRUE, 'DevOps');
INSERT INTO employees VALUES (103, 'Alice', 'Johnson', 'alice.j@corp.com', 2, '2019-06-10', 60000.00, TRUE, 'HR Specialist');
INSERT INTO tasks VALUES (1001, 'Database Migration', 'Migrate the legacy db', 1, 'In Progress', '2024-12-31', 101);
INSERT INTO tasks VALUES (1002, 'Performance Tuning', 'Optimize queries', 2, 'Open', '2024-11-30', 102);
INSERT INTO tasks VALUES (1003, 'Training Session', 'Conduct staff training', 3, 'Open', '2024-10-15', 103);
INSERT INTO project_assignments VALUES (1, 101, 1001, '2024-09-01', 40, 'High priority task');
INSERT INTO project_assignments VALUES (2, 102, 1002, '2024-09-05', 20, 'System optimization');
INSERT INTO project_assignments VALUES (3, 103, 1003, '2024-09-10', 10, 'Mandatory HR event');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN milestone_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;
ALTER TABLE staff RENAME COLUMN given_name TO first_name;
ALTER TABLE staff RENAME COLUMN family_name TO last_name;
ALTER TABLE tasks RENAME TO work_items;
ALTER TABLE work_items RENAME COLUMN title TO task_title;
ALTER TABLE project_assignments RENAME TO team_allocations;
ALTER TABLE team_allocations RENAME COLUMN hours_allocated TO budgeted_hours;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE staff ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE work_items ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE team_allocations ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE staff ADD COLUMN birth_date DATE;
ALTER TABLE work_items ADD COLUMN category VARCHAR(50);
ALTER TABLE team_allocations ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE staff ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE work_items ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE team_allocations ADD COLUMN project_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE staff ADD COLUMN supervisor_id INTEGER;
ALTER TABLE work_items ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE team_allocations ADD COLUMN approval_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE staff ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE work_items ADD COLUMN tags VARCHAR(255);
ALTER TABLE team_allocations ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN state_code VARCHAR(5);
ALTER TABLE staff ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE work_items ADD COLUMN error_count INTEGER;
ALTER TABLE team_allocations ADD COLUMN duration_days INTEGER;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE staff ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE work_items ADD COLUMN feedback_note TEXT;
ALTER TABLE team_allocations ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE staff ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE work_items ADD COLUMN severity_level INTEGER;
ALTER TABLE team_allocations ADD COLUMN allocation_method VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE staff ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE work_items ADD COLUMN completion_percentage INTEGER;
ALTER TABLE team_allocations ADD COLUMN sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN founding_date DATE;
ALTER TABLE staff ADD COLUMN home_address TEXT;
ALTER TABLE work_items ADD COLUMN auto_escalate BOOLEAN DEFAULT FALSE;
ALTER TABLE team_allocations ADD COLUMN request_id INTEGER;
ALTER TABLE departments ADD COLUMN company_code VARCHAR(10);
ALTER TABLE staff ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE work_items ADD COLUMN bug_report_url VARCHAR(255);
ALTER TABLE team_allocations ADD COLUMN sync_status VARCHAR(20) DEFAULT 'Synced';
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE staff ADD COLUMN clearance_level INTEGER;
ALTER TABLE work_items ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE team_allocations ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE staff ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE work_items ADD COLUMN deployment_date DATE;
ALTER TABLE team_allocations ADD COLUMN final_approval_date DATE;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE staff ADD COLUMN language_code VARCHAR(10);
ALTER TABLE work_items ADD COLUMN testing_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE team_allocations ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN profit_center VARCHAR(20);
ALTER TABLE staff ADD COLUMN gender VARCHAR(10);
ALTER TABLE work_items ADD COLUMN developer_comments TEXT;
ALTER TABLE team_allocations ADD COLUMN client_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE staff ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE work_items ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE team_allocations ADD COLUMN contract_id INTEGER;
ALTER TABLE departments ADD COLUMN iso_standard VARCHAR(10);
ALTER TABLE staff ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE work_items ADD COLUMN sprint_id INTEGER;
ALTER TABLE team_allocations ADD COLUMN log_entry_id INTEGER;