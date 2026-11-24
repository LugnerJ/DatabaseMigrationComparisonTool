DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INT,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200),
    deadline DATE,
    priority INT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(20)
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    change_date TIMESTAMP WITH TIME ZONE,
    note TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    dept_id INT REFERENCES departments(dept_id)
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (dept_name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Operations', 300000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Research', 450000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'j.doe@company.com', 80000, '2020-01-15');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'j.smith@company.com', 85000, '2019-03-22');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Alice', 'Brown', 'a.brown@company.com', 65000, '2021-06-10');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Bob', 'White', 'b.white@company.com', 55000, '2022-09-01');

INSERT INTO projects (name, deadline, priority) VALUES ('Cloud Migration', '2024-12-31', 1);
INSERT INTO projects (name, deadline, priority) VALUES ('SEO Audit', '2024-06-30', 2);
INSERT INTO projects (name, deadline, priority) VALUES ('Training Program', '2024-09-15', 3);

INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, emp_id, role) VALUES (2, 3, 'Analyst');

INSERT INTO tasks (project_id, title, description, status) VALUES (1, 'Setup VPC', 'Configure AWS VPC infrastructure', 'In Progress');
INSERT INTO tasks (project_id, title, description, status) VALUES (1, 'Data Migration', 'Move legacy data to RDS', 'Pending');
INSERT INTO tasks (project_id, title, description, status) VALUES (2, 'Keyword Research', 'Identify target keywords', 'Completed');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE task_logs ADD COLUMN changed_by INT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE task_logs ADD COLUMN comment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_reviewed DATE;
ALTER TABLE tasks ADD COLUMN blocked_by INT;
ALTER TABLE project_members ADD COLUMN joined_date DATE;
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE departments ADD COLUMN floor_level INT;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN closure_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE task_logs ADD COLUMN is_automatic BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN team_size_target INT;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN quality_score INT;
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN workflow_state VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN impact_analysis TEXT;
ALTER TABLE tasks ADD COLUMN flag_status BOOLEAN;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_experience INT;
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE tasks ADD COLUMN due_time TIME;
ALTER TABLE task_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE task_logs ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_coverage_pct INT;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE task_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_department_id INT;
ALTER TABLE tasks ADD COLUMN issue_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_region VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN delivery_model VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN log_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_factor INT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50)