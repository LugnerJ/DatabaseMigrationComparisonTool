DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    dept_id INT,
    status VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    assigned_to INT,
    due_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(emp_id)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

INSERT INTO departments (dept_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2);
INSERT INTO projects (project_id, project_name, dept_id, status) VALUES (500, 'Cloud Migration', 1, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1001, 500, 'Setup Server', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1002, 500, 'Configure DB', 2, 101);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN location_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_level INT;
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_confirmed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN vendor_reference_code VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurring_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN training_hours_completed INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN primary_stakeholder VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_score DECIMAL(3,2);
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employees ADD COLUMN language_fluency_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_id INT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_work_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE project_tasks ADD COLUMN work_order_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_logo_url TEXT;
ALTER TABLE employees ADD COLUMN date_of_last_review DATE;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;