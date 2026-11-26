DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 0,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_phases (
    phase_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    phase_name VARCHAR(50),
    seq_order INTEGER,
    duration_days INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(phase_id),
    task_desc TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO project_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_phases TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_admin;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_phases TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (2, 'Sales', 'SLS');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (3, 'HR', 'HRM');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (4, 'Marketing', 'MKT');
INSERT INTO departments (dept_id, dept_name, dept_code) VALUES (5, 'Support', 'SUP');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (104, 'David', 'Wilson', 'david@company.com', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4);

INSERT INTO projects (proj_id, proj_name, status, manager_id) VALUES (1, 'Alpha', 'active', 101);
INSERT INTO projects (proj_id, proj_name, status, manager_id) VALUES (2, 'Beta', 'active', 102);

INSERT INTO project_phases (phase_id, proj_id, phase_name, seq_order) VALUES (1, 1, 'Design', 1);
INSERT INTO project_phases (phase_id, proj_id, phase_name, seq_order) VALUES (2, 1, 'Build', 2);

INSERT INTO project_tasks (task_id, phase_id, task_desc, assigned_to, priority) VALUES (1, 1, 'UI Layout', 101, 1);
INSERT INTO project_tasks (task_id, phase_id, task_desc, assigned_to, priority) VALUES (2, 1, 'DB Schema', 102, 1);
INSERT INTO project_tasks (task_id, phase_id, task_desc, assigned_to, priority) VALUES (3, 2, 'API Integration', 101, 2);

INSERT INTO project_members (proj_id, emp_id, role_assigned) VALUES (1, 101, 'Lead');
INSERT INTO project_members (proj_id, emp_id, role_assigned) VALUES (1, 102, 'Developer');
INSERT INTO project_members (proj_id, emp_id, role_assigned) VALUES (2, 103, 'Manager');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE employees ADD COLUMN reports_to INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_ref_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);