DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    allocated_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 1000000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 2000000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 95000.00, 1, TRUE, 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 85000.00, 1, TRUE, 'Senior Developer');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie.davis@corp.com', '2019-06-10', 75000.00, 2, TRUE, 'HR Manager');

INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 101, 1, 'in-progress');
INSERT INTO projects VALUES (5002, 'Database Optimization', '2023-06-01', '2023-12-31', 102, 2, 'planned');

INSERT INTO project_tasks VALUES (9001, 5001, 'Setup Infrastructure', 101, '2023-02-01', 40, TRUE);
INSERT INTO project_tasks VALUES (9002, 5001, 'Data Migration', 102, '2023-05-01', 120, FALSE);
INSERT INTO project_tasks VALUES (9003, 5002, 'Index Tuning', 102, '2023-07-01', 60, FALSE);

INSERT INTO project_assignments VALUES (1, 101, 5001, 'Lead', 100);
INSERT INTO project_assignments VALUES (2, 102, 5001, 'Developer', 50);
INSERT INTO project_assignments VALUES (3, 102, 5002, 'Lead', 50);

ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN log_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN overhead_cost NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan BOOLEAN;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN task_allocation_id INTEGER;
ALTER TABLE projects ADD COLUMN security_level_id INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN management_style VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_state VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN shift_assignment VARCHAR(20)