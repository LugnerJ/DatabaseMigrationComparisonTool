DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_developer;
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (1, 'Engineering', 'Berlin', 500000.00);
INSERT INTO departments (department_id, department_name, location_city, budget_allocation) VALUES (2, 'Design', 'Munich', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Senior Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 65000, 'Developer');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 101);
INSERT INTO tasks (task_id, project_id, assigned_to, description, priority, deadline, is_completed) VALUES (5001, 1, 102, 'Setup VPC environment', 1, '2023-06-01 12:00:00', FALSE);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (10001, 5001, 101, 'Ensure security groups are locked down.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 102, 'Backend lead', 40);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'Public';
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN director_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN roadmap_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN git_repository VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE tasks ADD COLUMN milestone_date DATE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 25;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN pension_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'EUR';
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN cost_object VARCHAR(20);
ALTER TABLE tasks ADD COLUMN error_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN sub_contractor_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN read_receipt BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start VARCHAR(5);
ALTER TABLE tasks ADD COLUMN automated_test_result BOOLEAN;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN hr_representative_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN internal_rate_of_return NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE departments ADD COLUMN global_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE task_comments ADD COLUMN system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN hardware_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN effort_variance NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN cross_reference_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(15);
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN response_time_ms INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_taken INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN access_key VARCHAR(128);
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN manager_contact_id INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_marker VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_status VARCHAR(20)