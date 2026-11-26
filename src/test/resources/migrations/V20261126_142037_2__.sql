DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    head_of_dept VARCHAR(255)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active',
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);
CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    progress_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    category VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES employee_tasks(task_id),
    project_name VARCHAR(255),
    assigned_date TIMESTAMP WITHOUT TIME ZONE DEFAULT LOCALTIMESTAMP,
    billing_rate NUMERIC(12, 2),
    notes TEXT,
    tag_list VARCHAR(500),
    reviewer_name VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_name, dept_code, budget_limit, head_of_dept) VALUES ('Engineering', 'ENG', 500000.00, 'Alice Smith');
INSERT INTO departments (dept_name, dept_code, budget_limit, head_of_dept) VALUES ('Human Resources', 'HR', 150000.00, 'Bob Jones');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, city, country) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'New York', 'USA');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, city, country) VALUES ('Jane', 'Roe', 'jane.roe@corp.com', 2, 65000, 'London', 'UK');
INSERT INTO employee_tasks (emp_id, title, description, priority, category) VALUES (1, 'Database Refactor', 'Update all schemas', 2, 'DevOps');
INSERT INTO employee_tasks (emp_id, title, description, priority, category) VALUES (2, 'Employee Onboarding', 'Prepare documents', 1, 'Admin');
INSERT INTO project_assignments (task_id, project_name, billing_rate, notes) VALUES (1, 'Alpha', 150.00, 'High urgency');
INSERT INTO project_assignments (task_id, project_name, billing_rate, notes) VALUES (2, 'Beta', 120.00, 'Standard onboarding');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN hardware_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employee_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN meeting_url VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN code_repository VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN tech_stack_tags VARCHAR(500);
ALTER TABLE employee_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN security_scan_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN peer_reviewed_by VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_tasks ADD COLUMN sprint_goal_alignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_tasks ADD COLUMN audit_log_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(255);
ALTER TABLE departments ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN active_projects_count INTEGER;
ALTER TABLE departments ADD COLUMN total_staff_fte NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN internal_wiki_page VARCHAR(500);
ALTER TABLE departments ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_schedule VARCHAR(100);
ALTER TABLE departments ADD COLUMN service_level_agreement_target VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_client_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(50);