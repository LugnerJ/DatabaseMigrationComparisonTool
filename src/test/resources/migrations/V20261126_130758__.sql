DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER,
    total_estimated_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE,
    priority_score INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Developer', TRUE, 5);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 95000, 'Engineering Lead', TRUE, 10);
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'bob.brown@corp.com', 2, '2019-06-10', 70000, 'Marketing Specialist', TRUE, 3);
INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 1, 2000);
INSERT INTO projects VALUES (1002, 'Brand Refresh', '2023-02-01', '2023-08-01', 103, 2, 1500);
INSERT INTO project_tasks VALUES (5001, 1001, 'Configure AWS VPC', 101, 'In Progress', '2023-05-01', 1);
INSERT INTO project_tasks VALUES (5002, 1001, 'Database Schema Design', 101, 'Completed', '2023-04-15', 2);
INSERT INTO project_tasks VALUES (5003, 1002, 'Update Logo Assets', 103, 'Pending', '2023-06-01', 3);
INSERT INTO task_comments VALUES (9001, 5001, 101, 'Initial setup complete.', CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (9002, 5002, 102, 'Looks good.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (1, 1001, 101, 'Developer', CURRENT_DATE);
INSERT INTO project_assignments VALUES (2, 1001, 102, 'Project Lead', CURRENT_DATE);
INSERT INTO project_assignments VALUES (3, 1002, 103, 'Marketing Lead', CURRENT_DATE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE projects ADD COLUMN budget_approved_by INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN is_repeatable BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE departments ADD COLUMN accounting_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN portfolio_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_granted_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN custom_metadata_json TEXT;
ALTER TABLE task_comments ADD COLUMN user_agent_info VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN delegation_target_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN operation_hours_start TIME;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN auto_renewal BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN cleaning_crew_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN kanban_column_id INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_id INTEGER;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE departments ADD COLUMN access_control_policy VARCHAR(500);
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN audio_file_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2)