DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    hours_allocated NUMERIC(10, 2)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT, UPDATE ON tasks TO employee_user;
GRANT SELECT ON projects TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'New York', CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'San Francisco', CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@company.com', 1, '2020-01-15', TRUE, 85000.00);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', 1, '2021-03-22', TRUE, 92000.00);
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (502, 'Brand Refresh', '2023-06-01', '2023-11-30', 'Planning', 2);
INSERT INTO tasks VALUES (1001, 501, 'Setup Database Cluster', 101, '2023-05-01 17:00:00', 8);
INSERT INTO tasks VALUES (1002, 501, 'Optimize Queries', 102, '2023-06-01 17:00:00', 9);
INSERT INTO project_assignments VALUES (9001, 501, 101, 'Lead Developer', 120.50);
INSERT INTO project_assignments VALUES (9002, 501, 102, 'Database Admin', 95.00);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN progress_percent INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_allocation_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN blockers_found BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_internal VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE projects ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN net_capacity_slots INTEGER;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_time_hours NUMERIC(5, 1);
ALTER TABLE projects ADD COLUMN external_id_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN timezone_offset INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level VARCHAR(20)