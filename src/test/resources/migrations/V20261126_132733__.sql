DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 95000);
INSERT INTO projects (project_name, priority, status) VALUES ('Migration Alpha', 1, 'In Progress');
INSERT INTO projects (project_name, priority, status) VALUES ('Data Cleanup', 2, 'Planning');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Complete', '2024-06-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 2 Complete', '2024-09-01');
INSERT INTO employee_assignments (employee_id, project_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO employee_assignments (employee_id, project_id, hours_allocated) VALUES (2, 1, 60);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 1, 'Setup DB', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Write Queries', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE employee_assignments ADD COLUMN start_date DATE;
ALTER TABLE employee_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;
ALTER TABLE employees ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employee_assignments ADD COLUMN utilization_rate FLOAT;
ALTER TABLE project_milestones ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN severity_code INTEGER;
ALTER TABLE employee_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN stakeholder_signoff BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE project_milestones ADD COLUMN review_meeting_required BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN project_role_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN risk_rating VARCHAR(50);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employee_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN task_id_list VARCHAR(1000);
ALTER TABLE project_milestones ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE employee_assignments ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE project_milestones ADD COLUMN status_report_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE project_milestones ADD COLUMN milestone_group_id INTEGER;
ALTER TABLE departments ADD COLUMN is_global BOOLEAN;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE employee_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN created_by_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN employee_status_history TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_multiplier FLOAT;
ALTER TABLE employee_assignments ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN project_participation_ratio FLOAT;
ALTER TABLE project_milestones ADD COLUMN sequence_order INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN portfolio_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_passed_date DATE;
ALTER TABLE employee_assignments ADD COLUMN performance_score FLOAT;
ALTER TABLE project_milestones ADD COLUMN target_budget_impact NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employee_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN dependencies_resolved BOOLEAN;
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_donor BOOLEAN;
ALTER TABLE projects ADD COLUMN steering_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employee_assignments ADD COLUMN remote_work_permitted BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN feedback_received TEXT;
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN billing_cycle_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE employee_assignments ADD COLUMN project_manager_approval_date DATE;
ALTER TABLE project_milestones ADD COLUMN next_milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_factor FLOAT;
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE employee_assignments ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description_notes TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE employee_assignments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN compliance_check_date DATE;
ALTER TABLE departments ADD COLUMN internal_name_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_completion_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE employee_assignments ADD COLUMN work_location_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN fiscal_quarter_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_report_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_dependencies_cleared BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN resource_allocation_method VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN quality_gate_status VARCHAR(50)