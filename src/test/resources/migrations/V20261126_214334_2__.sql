DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    status VARCHAR(20),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 95000, 1, '2020-01-15', 'Lead Eng');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 65000, 1, '2021-03-22', 'Junior Eng');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1, 'Data Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO tasks (task_id, project_id, title, description, status, assigned_to, deadline, estimated_hours) VALUES (500, 1, 'Schema Design', 'Create core tables', 'IN_PROGRESS', 102, '2023-06-01 12:00:00', 40);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9000, 500, 101, 'Ensure indices are optimized.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 500, 102, 'Will do, applying B-Tree.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (1, 1, 101, 'Manager');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (2, 1, 102, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN last_status_change TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN reactions TEXT;
ALTER TABLE employees ADD COLUMN reports_to_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(100);
ALTER TABLE tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN medical_clearance DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN sprint_frequency VARCHAR(20);
ALTER TABLE tasks ADD COLUMN deployment_gate_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_rate INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN office_timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN review_cycle_months INTEGER;
ALTER TABLE tasks ADD COLUMN regression_suite_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dev_ops_pipeline_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN fire_safety_zone VARCHAR(10);
ALTER TABLE projects ADD COLUMN support_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN log_file_location VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE employees ADD COLUMN payroll_bank_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN parking_allocation_id INTEGER;
ALTER TABLE projects ADD COLUMN archival_policy VARCHAR(20);
ALTER TABLE tasks ADD COLUMN timeout_limit_seconds INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours_allowed INTEGER;
ALTER TABLE employees ADD COLUMN signature_file_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN accessibility_rating INTEGER;
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(20);
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(20)