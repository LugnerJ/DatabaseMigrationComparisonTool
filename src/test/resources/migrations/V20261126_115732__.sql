DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    notes TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON employees TO manager_user;

INSERT INTO departments (dept_id, dept_name, location_city, budget_allocation) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (dept_id, dept_name, location_city, budget_allocation) VALUES (2, 'HR', 'Munich', 200000.00);
INSERT INTO departments (dept_id, dept_name, location_city, budget_allocation) VALUES (3, 'Sales', 'Hamburg', 350000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 85000, 1, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, 1, '2019-03-22');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 60000, 2, '2021-06-01');

INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (5002, 'Security Audit', '2023-02-15', 'Planned', 2);
INSERT INTO projects (project_id, project_name, start_date, status, priority_level) VALUES (5003, 'Office Expansion', '2023-05-10', 'Planned', 3);

INSERT INTO project_tasks (task_id, project_id, emp_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (1, 5001, 101, 'Architecture Design', 40, 35, 100);
INSERT INTO project_tasks (task_id, project_id, emp_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (2, 5001, 102, 'Database Setup', 80, 60, 75);
INSERT INTO project_tasks (task_id, project_id, emp_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (3, 5001, 101, 'API Development', 120, 10, 10);
INSERT INTO project_tasks (task_id, project_id, emp_id, task_name, estimated_hours, actual_hours, completion_percentage) VALUES (4, 5002, 103, 'Compliance Check', 50, 0, 0);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN reporting_manager_id INTEGER;

ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);

INSERT INTO departments (dept_id, dept_name, location_city, budget_allocation) VALUES (4, 'Marketing', 'Berlin', 150000.00);
INSERT INTO departments (dept_id, dept_name, location_city, budget_allocation) VALUES (5, 'Legal', 'Frankfurt', 100000.00);

UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Database Admin' WHERE emp_id = 102;
UPDATE employees SET job_title = 'HR Manager' WHERE emp_id = 103;

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 5001;
UPDATE projects SET category = 'Security' WHERE project_id = 5002;
UPDATE projects SET category = 'Facilities' WHERE project_id = 5003;

UPDATE project_tasks SET is_billable = TRUE WHERE task_id = 1;
UPDATE project_tasks SET is_billable = TRUE WHERE task_id = 2;
UPDATE project_tasks SET is_billable = FALSE WHERE task_id = 3;
UPDATE project_tasks SET is_billable = TRUE WHERE task_id = 4;

ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;

ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN highest_education VARCHAR(100);

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE projects ADD COLUMN meeting_cadence VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_tools_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN success_metrics TEXT;

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;

UPDATE employees SET gender = 'M' WHERE emp_id = 101;
UPDATE employees SET gender = 'F' WHERE emp_id = 102;
UPDATE employees SET gender = 'F' WHERE emp_id = 103;

UPDATE projects SET team_size = 5 WHERE project_id = 5001;
UPDATE projects SET team_size = 3 WHERE project_id = 5002;
UPDATE projects SET team_size = 2 WHERE project_id = 5003;

UPDATE project_tasks SET peer_reviewed = TRUE WHERE task_id = 1;
UPDATE project_tasks SET peer_reviewed = FALSE WHERE task_id = 2;
UPDATE project_tasks SET peer_reviewed = FALSE WHERE task_id = 3;
UPDATE project_tasks SET peer_reviewed = TRUE WHERE task_id = 4;

ALTER TABLE departments ADD COLUMN office_building_id INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE departments ADD COLUMN requires_vpn BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN access_badge_uid VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);

ALTER TABLE projects ADD COLUMN total_budget_spent NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN actual_start_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN actual_end_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN assigned_room_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN required_skills VARCHAR(500);

UPDATE departments SET requires_vpn = FALSE WHERE dept_id = 2;
UPDATE departments SET requires_vpn = TRUE WHERE dept_id = 1;

UPDATE employees SET primary_language = 'English' WHERE emp_id = 101;
UPDATE employees SET primary_language = 'German' WHERE emp_id = 102;
UPDATE employees SET primary_language = 'German' WHERE emp_id = 103;

UPDATE projects SET total_budget_spent = 25000.00 WHERE project_id = 5001;
UPDATE projects SET total_budget_spent = 5000.00 WHERE project_id = 5002;
UPDATE projects SET total_budget_spent = 0.00 WHERE project_id = 5003;

UPDATE project_tasks SET blocker_flag = FALSE WHERE task_id = 1;
UPDATE project_tasks SET blocker_flag = TRUE WHERE task_id = 2;
UPDATE project_tasks SET blocker_flag = FALSE WHERE task_id = 3;
UPDATE project_tasks SET blocker_flag = FALSE WHERE task_id = 4;

ALTER TABLE departments ADD COLUMN annual_performance_goal TEXT;
ALTER TABLE departments ADD COLUMN strategy_document_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_wing CHAR(1);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;

ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address_zipcode VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_expiry_date DATE;
ALTER TABLE employees ADD COLUMN work_permit_type VARCHAR(50);

ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;

ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;

UPDATE departments SET is_active_dept = TRUE WHERE dept_id = 1;
UPDATE departments SET is_active_dept = TRUE WHERE dept_id = 2;
UPDATE departments SET is_active_dept = TRUE WHERE dept_id = 3;
UPDATE departments SET is_active_dept = TRUE WHERE dept_id = 4;
UPDATE departments SET is_active_dept = TRUE WHERE dept_id = 5;

UPDATE projects SET governance_board_approval = TRUE WHERE project_id = 5001;
UPDATE projects SET governance_board_approval = FALSE WHERE project_id = 5002;
UPDATE projects SET governance_board_approval = FALSE WHERE project_id = 5003;

UPDATE project_tasks SET archive_status = FALSE WHERE task_id = 1;
UPDATE project_tasks SET archive_status = FALSE WHERE task_id = 2;
UPDATE project_tasks SET archive_status = FALSE WHERE task_id = 3;
UPDATE project_tasks SET archive_status = FALSE WHERE task_id = 4;

COMMIT;