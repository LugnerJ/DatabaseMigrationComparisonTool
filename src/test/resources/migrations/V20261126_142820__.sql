DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    birth_date DATE,
    contact_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_details (
    detail_id INTEGER PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    description TEXT,
    milestones_completed INTEGER,
    total_milestones INTEGER,
    risk_level VARCHAR(20)
);

CREATE TABLE employee_projects (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;

GRANT SELECT ON TABLE departments TO data_analyst;
GRANT SELECT ON TABLE employees TO data_analyst;
GRANT SELECT ON TABLE projects TO data_analyst;
GRANT SELECT ON TABLE project_details TO data_analyst;
GRANT SELECT ON TABLE employee_projects TO data_analyst;
GRANT SELECT ON TABLE project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (101, 'John', 'Doe', 'jdoe@example.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', '2019-03-22', 95000.00, 1, 'Tech Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (103, 'Alice', 'Johnson', 'ajohnson@example.com', '2021-06-10', 70000.00, 2, 'Marketing Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (501, 'Infrastructure Upgrade', '2023-01-01', '2023-12-31', 'In Progress', 1, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority, owner_id) VALUES (502, 'New Web Portal', '2023-05-01', '2024-05-01', 'Planning', 2, 101);

INSERT INTO project_details (detail_id, project_id, description, milestones_completed, total_milestones, risk_level) VALUES (1, 501, 'Complete overhaul of server infrastructure', 5, 10, 'Medium');
INSERT INTO project_details (detail_id, project_id, description, milestones_completed, total_milestones, risk_level) VALUES (2, 502, 'Customer facing web application development', 1, 15, 'Low');

INSERT INTO employee_projects (assignment_id, employee_id, project_id, role_assigned) VALUES (1, 101, 501, 'Lead Architect');
INSERT INTO employee_projects (assignment_id, employee_id, project_id, role_assigned) VALUES (2, 102, 501, 'Project Manager');
INSERT INTO employee_projects (assignment_id, employee_id, project_id, role_assigned) VALUES (3, 103, 502, 'Product Owner');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1001, 501, 'Install Servers', 101, '2023-08-01', TRUE, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1002, 501, 'Configure Network', 102, '2023-09-01', FALSE, 60);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours) VALUES (1003, 502, 'UI Design', 103, '2023-10-01', FALSE, 120);

ALTER TABLE employees ADD COLUMN seniority_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Normal';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employee_projects ADD COLUMN hourly_rate_charged NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_details ADD COLUMN budget_utilized NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(100);
ALTER TABLE project_details ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employee_projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(200);
ALTER TABLE project_details ADD COLUMN resource_allocation_strategy VARCHAR(100);
ALTER TABLE employee_projects ADD COLUMN evaluation_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE departments ADD COLUMN operating_region VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_details ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE employee_projects ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE project_details ADD COLUMN regulatory_compliance_status BOOLEAN;
ALTER TABLE employee_projects ADD COLUMN override_permission_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN feasibility_score NUMERIC(5, 2);
ALTER TABLE project_details ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE employee_projects ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN auto_escalate BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_details ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE employee_projects ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN target_performance_metrics VARCHAR(255);