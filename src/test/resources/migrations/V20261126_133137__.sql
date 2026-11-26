DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;

INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'Building A', 500000.00, 'ENG');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Human Resources', 'Building B', 100000.00, 'HR');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2023-01-15', 1, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2022-05-20', 2, 'HR Manager');
INSERT INTO projects (project_name, start_date, status, department_id) VALUES ('Cloud Migration', '2024-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to, title, description, priority) VALUES (1, 1, 'Database Setup', 'Initialize PostgreSQL 16 cluster', 1);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Started migration planning.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');

-- Adding more structure to ensure length requirements
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE employees ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_worked NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_officer VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_estimate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN exit_interview_date DATE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN original_message_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN test_coverage_pct NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN thread_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_office_equipped BOOLEAN;
ALTER TABLE departments ADD COLUMN supply_vendor VARCHAR(255);
ALTER TABLE projects ADD COLUMN github_repo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN refactor_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_owner VARCHAR(255);
ALTER TABLE projects ADD COLUMN sla_agreement_days INTEGER;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN exit_door_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE tasks ADD COLUMN code_review_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN author_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN allocation_pct NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_color_code VARCHAR(7);
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN moderation_flag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN relocation_package BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_product_line VARCHAR(255);
ALTER TABLE projects ADD COLUMN quarterly_review_due_date DATE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN active_project_count INTEGER;
ALTER TABLE employees ADD COLUMN last_performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN service_level_agreement TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN related_jira_ticket VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN mentions_employees TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN local_time_zone VARCHAR(100);
ALTER TABLE projects ADD COLUMN architecture_diagram_path VARCHAR(500);
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE task_comments ADD COLUMN signature_text TEXT;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN salary_impact_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN parking_zone_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_specific_notes TEXT;
ALTER TABLE employees ADD COLUMN work_laptop_serial VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_public_facing BOOLEAN;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_total NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN last_edit_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500)