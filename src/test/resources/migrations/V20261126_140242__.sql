DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority INTEGER,
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    commenter_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assigned_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT ON tasks TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 100000);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 1, 85000, 'Junior Dev');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority, status) VALUES (5001, 'Database Migration', '2023-01-01', '2023-12-31', 1, 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, task_description, due_date, estimated_hours, actual_hours, completion_percentage) VALUES (9001, 5001, 101, 'Design schema', '2023-02-01', 40, 35, 100);
INSERT INTO task_comments (comment_id, task_id, commenter_id, comment_text) VALUES (1, 9001, 101, 'Initial schema design complete');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (1, 5001, 101, 'Architect', '2023-01-01');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN head_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN progress_notes TEXT;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN verified_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN primary_role BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN power_consumption NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN full_time_equivalent BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN ventilation_system VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_residency VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_capacity INTEGER;
ALTER TABLE projects ADD COLUMN quality_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN appraisal_score INTEGER;
ALTER TABLE employees ADD COLUMN driving_license VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_id INTEGER;
ALTER TABLE employees ADD COLUMN vacation_balance INTEGER;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_cert VARCHAR(50);
ALTER TABLE tasks ADD COLUMN peer_review_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encrypted_content BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN loyalty_points INTEGER;
ALTER TABLE departments ADD COLUMN alarm_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN impact_analysis TEXT;
ALTER TABLE tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN original_message_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_extinguisher_count INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE tasks ADD COLUMN regulatory_tag VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center_id VARCHAR(20)