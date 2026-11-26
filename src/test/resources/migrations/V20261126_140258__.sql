DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 150000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2022-01-15', 95000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@example.com', '2022-02-20', 88000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@example.com', '2023-03-10', 75000.00);
INSERT INTO projects (owner_id, title, description, start_date, end_date, budget_allocated) VALUES (1, 'Cloud Migration', 'Migrate all servers to AWS', '2024-01-01', '2024-12-31', 100000.00);
INSERT INTO projects (owner_id, title, description, start_date, end_date, budget_allocated) VALUES (1, 'Security Audit', 'Comprehensive audit of internal tools', '2024-06-01', '2024-08-01', 50000.00);
INSERT INTO project_tasks (project_id, assigned_to, task_name, details, due_date, is_completed) VALUES (1, 2, 'Setup VPC', 'Configure network architecture', '2024-02-01', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, details, due_date, is_completed) VALUES (1, 1, 'Data Backup', 'Ensure full database backup', '2024-02-15', FALSE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, details, due_date, is_completed) VALUES (2, 2, 'Password Policy Review', 'Review all active password policies', '2024-06-15', FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'The VPC setup was completed ahead of schedule.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Confirming testing of the network reachability.');
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 1, 'Lead Architect', 400);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (1, 2, 'DevOps Engineer', 300);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 2, 'Security Consultant', 150);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE project_tasks RENAME COLUMN details TO task_description;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;
ALTER TABLE departments ADD CONSTRAINT unique_dept_name UNIQUE(department_name);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN progress_indicator INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN internal_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN override_hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE departments ADD COLUMN administrative_contact INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN impact_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN language_proficiency TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN management_style VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN founding_year INTEGER;
ALTER TABLE projects ADD COLUMN historical_data_linked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_minutes INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN unionized BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN operational_hours_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN branding_template_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN union_dues_paid BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE projects ADD COLUMN data_privacy_level INTEGER;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating_snapshot INTEGER;
ALTER TABLE departments ADD COLUMN global_office_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN site_map_location_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN financial_audit_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN yearly_performance_bonus NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN quality_checklist_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_from_home_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN renovation_date DATE;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN escalation_point_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN contract_renewal_date DATE;
ALTER TABLE departments ADD COLUMN office_manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN vendor_scorecard_rating NUMERIC(4, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_email_trigger_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN project_access_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_factor_calculation TEXT;
ALTER TABLE project_assignments ADD COLUMN temporary_access_revocation_date DATE;
ALTER TABLE departments ADD COLUMN environmental_compliance_cert VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN specialized_tools_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_utility_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_screening_clearance_date DATE;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN temporary_parking_spot_id VARCHAR(20)