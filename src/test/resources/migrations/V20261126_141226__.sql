DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary_level INTEGER,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(150) NOT NULL,
    estimated_hours NUMERIC(10,2),
    actual_hours NUMERIC(10,2),
    status VARCHAR(20),
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT ON project_assignments TO developer;
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 1001);
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'Marketing', 'Building B', 1002);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, '2020-01-15', 5, 'Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary_level, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, '2021-03-22', 3, 'Engineer');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level, description) VALUES (501, 'Infrastructure Upgrade', '2023-01-01', '2023-12-31', 101, 1, 'Core network migration');
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, status, due_date) VALUES (1001, 501, 'Setup VPN', 20.00, 15.50, 'Completed', '2023-02-15');
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, actual_hours, status, due_date) VALUES (1002, 501, 'Config Firewall', 40.00, NULL, 'In Progress', '2023-06-30');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (9001, 501, 102, 'Lead Developer', '2023-01-05');
ALTER TABLE departments ADD COLUMN active_flag INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_pct NUMERIC(5,2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN rotation_period VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN tech_stack_main VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retest_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN equipment_issued BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(20)