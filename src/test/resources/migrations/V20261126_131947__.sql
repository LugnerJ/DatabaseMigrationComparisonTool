DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INT,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_id INT REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority INT
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    due_date DATE,
    completion_percentage INT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(id),
    title VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    status VARCHAR(50),
    estimated_hours INT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_start DATE,
    allocation_end DATE
);
INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'US-01');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'US-02');
INSERT INTO employees (department_id, full_name, email, hire_date, salary_grade, job_title) VALUES (1, 'Alice Smith', 'alice@company.com', '2020-01-01', 5, 'Manager');
INSERT INTO employees (department_id, full_name, email, hire_date, salary_grade, job_title) VALUES (1, 'Bob Jones', 'bob@company.com', '2021-05-15', 3, 'Developer');
INSERT INTO projects (name, manager_id, start_date, end_date, priority) VALUES ('Cloud Migration', 1, '2023-01-01', '2024-01-01', 1);
INSERT INTO project_milestones (project_id, title, due_date, completion_percentage) VALUES (1, 'Infrastructure Setup', '2023-06-01', 100);
INSERT INTO tasks (milestone_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Setup DB', 2, 'Completed', 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Great job on the setup');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_manager;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN deadline_extension DATE;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_milestones ADD COLUMN stakeholders TEXT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_factor INT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INT REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INT;
ALTER TABLE tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE projects ADD COLUMN agile_methodology BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN story_points INT;
ALTER TABLE project_milestones ADD COLUMN gate_keeper_id INT REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_milestones ADD COLUMN audit_trail_id INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_milestones ADD COLUMN quality_assurance_pass BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_assignments ADD COLUMN payroll_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN remote_work_days INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN janitorial_schedule VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_review_score INT;
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_model VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_request_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN exit_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN task_quota INT;
ALTER TABLE task_comments ADD COLUMN encryption_key_ref VARCHAR(100);
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN last_modified_by INT REFERENCES employees(id);
ALTER TABLE project_milestones ADD COLUMN fiscal_year_target INT;
ALTER TABLE project_assignments ADD COLUMN vacation_accrual_rate NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN feedback_quality_index INT;