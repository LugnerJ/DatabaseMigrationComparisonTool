DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (dept_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, name, office_location, budget) VALUES (3, 'Sales', 'Building C', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 3, '2019-07-20', 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (101, 'Migration V1', '2023-01-01', '2023-12-31', 1, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (102, 'Cloud Integration', '2023-06-01', '2024-06-01', 1, 'PLANNED');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, deadline) VALUES (1, 101, 'Setup DB Schema', 1, 2, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, deadline) VALUES (2, 101, 'Write Migrations', 2, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, deadline) VALUES (3, 102, 'Select Provider', 1, 1, '2023-07-01 17:00:00');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (1, 101, 1, 'Manager', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (2, 101, 2, 'Developer', 400);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (3, 102, 1, 'Manager', 200);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNED';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN email TO contact_email;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE staff ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE staff ADD COLUMN office_building VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_comment TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE staff ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE staff ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN hr_contact_id INTEGER;
ALTER TABLE staff ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_path TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE staff ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE staff ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cafeteria_access BOOLEAN DEFAULT TRUE;
ALTER TABLE staff ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_tracking_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_authorized BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN safety_code VARCHAR(20);
ALTER TABLE staff ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN legacy_code VARCHAR(50);
ALTER TABLE staff ADD COLUMN retirement_date DATE;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE departments ADD COLUMN accounting_gl_code VARCHAR(20);
ALTER TABLE staff ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id INTEGER;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(45);
ALTER TABLE staff ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN rollback_script_path TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_date DATE;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN time_zone_id VARCHAR(50);
ALTER TABLE staff ADD COLUMN primary_skill_set VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN expense_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN dev_ops_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating INTEGER;
ALTER TABLE staff ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE project_tasks ADD COLUMN feature_flag_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contribution_percent NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE departments ADD COLUMN accessibility_score INTEGER;
ALTER TABLE staff ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location_coordinates VARCHAR(100);
ALTER TABLE projects ADD COLUMN architecture_diagram_link TEXT;
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE staff ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN auto_scaling_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN network_subnet VARCHAR(20);
ALTER TABLE staff ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level_at_assignment INTEGER;
ALTER TABLE projects ADD COLUMN k8s_namespace VARCHAR(100)