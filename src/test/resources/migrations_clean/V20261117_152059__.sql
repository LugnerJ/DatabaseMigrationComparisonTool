DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    base_salary INTEGER,
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN employee_status_history TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN secondary_skill_set TEXT;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;

ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_reference_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(255);
ALTER TABLE projects ADD COLUMN technical_stack_description TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN resource_utilization_goal INTEGER;
ALTER TABLE projects ADD COLUMN quarterly_audit_date DATE;
ALTER TABLE projects ADD COLUMN approval_signature_data TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN release_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_frequency_target INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN rework_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN log_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notification_email_list TEXT;
ALTER TABLE project_tasks ADD COLUMN escalation_threshold_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN maintenance_window_id INTEGER;

INSERT INTO departments VALUES (1, 'Engineering', 'New York', 5000000, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (1, 'John', 'Doe', 'john.doe@example.com', 1, '2023-01-01', TRUE, 100000, '555-0101');
INSERT INTO projects VALUES (1, 'Apollo', '2023-01-01', '2024-01-01', 1, 'In Progress', 1, 'Core system migration');
INSERT INTO project_tasks VALUES (1, 1, 'Initialize Database', 1, '2023-02-01', FALSE, 20, 0, 'Phase 1 task');

INSERT INTO departments VALUES (2, 'Marketing', 'San Francisco', 2000000, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', 2, '2023-02-01', TRUE, 90000, '555-0102');
INSERT INTO projects VALUES (2, 'Branding', '2023-03-01', '2023-06-01', 2, 'Planned', 2, 'New brand identity');
INSERT INTO project_tasks VALUES (2, 2, 'Concept Drafting', 2, '2023-04-01', FALSE, 40, 0, 'Design phase');