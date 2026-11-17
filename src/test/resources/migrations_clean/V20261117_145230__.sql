DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    location_city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2)
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary_grade INTEGER
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    allocation_percentage INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Engineering', 'ENG', 'Berlin', 500000.00);
INSERT INTO departments (dept_name, dept_code, location_city, budget) VALUES ('Marketing', 'MKT', 'Paris', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title, salary_grade) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 1, 'Senior Dev', 5);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, job_title, salary_grade) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 1, 'Junior Dev', 3);
INSERT INTO projects (proj_name, start_date, end_date, status, lead_emp_id, priority_level) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 'ACTIVE', 1, 1);
INSERT INTO project_tasks (proj_id, task_title, description, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'Create subnets and security groups', '2023-07-01', 2, 40);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started', 2);
INSERT INTO project_assignments (proj_id, emp_id, role_description, allocation_percentage) VALUES (1, 1, 'Technical Lead', 100);
INSERT INTO project_assignments (proj_id, emp_id, role_description, allocation_percentage) VALUES (1, 2, 'Cloud Engineer', 100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'TODO';
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN gender CHAR(1);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN national_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN capacity_plan VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN timesheet_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN martial_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN dependents_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN vision_statement TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN code_review_url VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN formatting_syntax VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN mentor_emp_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN appraisal_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN hq_phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN web_portal_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN archive_date DATE;
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(4);
ALTER TABLE project_tasks ADD COLUMN recurring_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_work_permitted BOOLEAN DEFAULT TRUE;