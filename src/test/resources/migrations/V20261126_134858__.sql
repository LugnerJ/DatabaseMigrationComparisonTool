DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER,
    description TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    is_contractor BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_employee INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE,
    hours_allocated NUMERIC(10, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (2, 'Sales', 'Building B', 200000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_allocation) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (10, 'Lead Developer', 5);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (20, 'Sales Rep', 3);
INSERT INTO company_roles (role_id, role_name, access_level) VALUES (30, 'HR Admin', 4);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, role_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000.00, '2020-01-15', 1, 10);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, hire_date, department_id, role_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 75000.00, '2021-03-22', 2, 20);
INSERT INTO projects (project_id, project_name, start_date, estimated_cost, priority_level) VALUES (1001, 'Cloud Migration', '2023-01-01', 50000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, estimated_cost, priority_level) VALUES (1002, 'Sales Pipeline', '2023-02-01', 30000.00, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee, status) VALUES (5001, 1001, 'Setup VPC', 101, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to_employee, status) VALUES (5002, 1002, 'Lead outreach', 102, 'In Progress');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_date, hours_allocated) VALUES (9001, 1001, 101, '2023-01-05', 160.00);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, assignment_date, hours_allocated) VALUES (9002, 1002, 102, '2023-02-10', 80.00);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN company_phone_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN software_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN github_repo_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN meeting_room_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(20);
ALTER TABLE departments ADD COLUMN authorized_keys_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN vlan_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_comment TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_signature_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sprint_cycle_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_environment_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN production_deploy_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN root_cause_analysis_doc VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN security_audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN compliance_tag VARCHAR(50)