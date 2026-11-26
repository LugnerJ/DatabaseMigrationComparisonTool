DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000, 'Building E');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 1, '2020-01-15', 85000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', 1, '2021-03-22', 72000, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie.brown@company.com', 2, '2019-11-05', 65000, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana.prince@company.com', 3, '2022-07-10', 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Edward', 'Norton', 'edward.norton@company.com', 4, '2023-01-20', 68000, 'Sales Rep');
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Alpha', 'Development of new core', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Beta', 'Marketing campaign', '2023-02-01', '2023-06-01', 'Planning', 4);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Gamma', 'Internal hiring strategy', '2023-03-01', '2023-09-01', 'Active', 3);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Delta', 'Sales outreach', '2023-04-01', '2023-10-01', 'Active', 5);
INSERT INTO projects (title, description, start_date, end_date, status, manager_id) VALUES ('Epsilon', 'Data Analysis', '2023-05-01', '2023-11-01', 'Planning', 2);
INSERT INTO project_tasks (project_id, name, priority, deadline, is_completed) VALUES (1, 'Requirement gathering', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, name, priority, deadline, is_completed) VALUES (1, 'Database Design', 1, '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, name, priority, deadline, is_completed) VALUES (2, 'Design mockups', 2, '2023-03-15', FALSE);
INSERT INTO project_tasks (project_id, name, priority, deadline, is_completed) VALUES (3, 'Review policy', 3, '2023-04-01', FALSE);
INSERT INTO project_tasks (project_id, name, priority, deadline, is_completed) VALUES (4, 'Prospecting', 1, '2023-05-01', FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Completed successfully');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Still working on the schema');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Need assets from design team');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Policies are under review');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Contacted 10 prospects');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Marketing Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 3, 'HR Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Sales Representative');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN budget_allocation INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_preferences TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_step_required BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN roadmap_target_date DATE;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE departments ADD COLUMN overhead_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER;
ALTER TABLE departments ADD COLUMN annual_audit_date DATE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_accounting_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN team_id INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN configuration_profile VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_vision TEXT;
ALTER TABLE employees ADD COLUMN access_level_code INTEGER;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by_id INTEGER;
ALTER TABLE departments ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocking_issue_description TEXT;
ALTER TABLE departments ADD COLUMN internal_wiki_page TEXT;
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_on TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN;
ALTER TABLE departments ADD COLUMN procurement_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE departments ADD COLUMN service_level_agreement_days INTEGER;
ALTER TABLE employees ADD COLUMN employee_type_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_weighting_index NUMERIC(10, 4);
ALTER TABLE departments ADD COLUMN network_zone_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_call_tree_order INTEGER;
ALTER TABLE projects ADD COLUMN project_metadata_snapshot TEXT;
ALTER TABLE project_tasks ADD COLUMN cache_refresh_interval_seconds INTEGER