DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 80000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 95000, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, dept_id) VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1001, 10, 'Setup VPC', 101, 1, '2023-02-01 09:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1002, 10, 'Database Schema', 102, 1, '2023-03-01 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1003, 10, 'Firewall Rules', 101, 2, '2023-04-01 12:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1004, 10, 'Load Balancing', 102, 3, '2023-05-01 15:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1005, 10, 'Backup Strategy', 101, 1, '2023-06-01 10:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1006, 10, 'Monitoring Setup', 102, 2, '2023-07-01 08:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1007, 10, 'User Auth', 101, 1, '2023-08-01 11:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1008, 10, 'Logging', 102, 3, '2023-09-01 14:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1009, 10, 'Final Review', 101, 1, '2023-10-01 09:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1010, 10, 'Deployment', 102, 1, '2023-11-01 09:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1011, 10, 'Cleanup', 101, 4, '2023-12-01 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1012, 10, 'Documentation', 102, 2, '2023-12-15 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1013, 10, 'Handover', 101, 1, '2023-12-30 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1014, 10, 'Project Closure', 102, 1, '2023-12-31 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1015, 10, 'Audit', 101, 3, '2024-01-05 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1016, 10, 'Report', 102, 2, '2024-01-10 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1017, 10, 'Meeting', 101, 5, '2024-01-15 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1018, 10, 'Feedback', 102, 3, '2024-01-20 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1019, 10, 'Survey', 101, 4, '2024-01-25 17:00:00+00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, priority, deadline) VALUES (1020, 10, 'Review', 102, 2, '2024-01-30 17:00:00+00');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN ssn_placeholder VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_folder_path TEXT;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN access_level INTEGER;
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN site_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN favorite_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN wiki_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN testing_framework VARCHAR(50);
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(200);
ALTER TABLE employees ADD COLUMN dietary_severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE projects ADD COLUMN feature_set_ids VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN api_endpoint VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN integration_id VARCHAR(50)