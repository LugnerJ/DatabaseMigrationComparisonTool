DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    office_code VARCHAR(10),
    department_alias VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    internal_ref_number BIGINT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    birth_date DATE,
    address_line1 VARCHAR(200),
    city VARCHAR(50),
    postal_code VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_service INTEGER,
    performance_score FLOAT,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(dept_id),
    lead_id INTEGER REFERENCES employees(emp_id),
    estimated_cost INTEGER,
    actual_cost INTEGER,
    project_scope TEXT,
    notes TEXT,
    tag_identifier VARCHAR(30),
    review_cycle_days INTEGER,
    is_billable BOOLEAN,
    client_name VARCHAR(100)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(100),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date DATE,
    assigned_by INTEGER REFERENCES employees(emp_id),
    internal_priority INTEGER,
    milestone_description TEXT,
    feedback_notes TEXT,
    version_number VARCHAR(10),
    phase_category VARCHAR(50),
    approval_required BOOLEAN,
    is_locked BOOLEAN DEFAULT FALSE,
    review_required BOOLEAN,
    attachment_path VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    start_date DATE,
    end_date DATE,
    allocation_percentage INTEGER,
    is_primary_assignment BOOLEAN,
    weekly_hours_cap INTEGER,
    supervisor_id INTEGER REFERENCES employees(emp_id),
    notes_remarks TEXT,
    skill_level_required INTEGER,
    assignment_status VARCHAR(20),
    task_category VARCHAR(50),
    is_remote_work BOOLEAN,
    access_level_id INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN session_token VARCHAR(128);
ALTER TABLE employees ADD COLUMN account_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_milestones TO intern_user;
GRANT SELECT ON project_assignments TO intern_user;
GRANT developer_role TO intern_user;
GRANT manager_role TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (1, 'Engineering', 'Building A', 5000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (2, 'HR', 'Building B', 1000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (3, 'Marketing', 'Building C', 2000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (4, 'Finance', 'Building D', 3000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (5, 'Legal', 'Building E', 500000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (6, 'Sales', 'Building F', 4000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (7, 'Research', 'Building G', 7000000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (8, 'Support', 'Building H', 800000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (9, 'Operations', 'Building I', 1500000.00, TRUE);
INSERT INTO departments (dept_id, dept_name, location, budget, is_active) VALUES (10, 'IT', 'Building J', 2500000.00, TRUE);