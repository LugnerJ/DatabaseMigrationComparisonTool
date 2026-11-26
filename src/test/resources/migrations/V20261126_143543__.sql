DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(id)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@example.com', '2023-01-15', 75000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2023-02-20', 82000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2023-03-10', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@example.com', '2023-04-05', 68000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', '2023-05-12', 72000.00);
INSERT INTO departments (dept_name, location, manager_id) VALUES ('Engineering', 'New York', 3);
INSERT INTO departments (dept_name, location, manager_id) VALUES ('Marketing', 'San Francisco', 2);
INSERT INTO projects (project_name, start_date, end_date, budget, status, dept_id) VALUES ('Cloud Migration', '2024-01-01', '2024-06-30', 500000.00, 'active', 1);
INSERT INTO projects (project_name, start_date, end_date, budget, status, dept_id) VALUES ('Global Launch', '2024-02-01', '2024-12-31', 1200000.00, 'active', 2);
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 4, 'QA Engineer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Marketing Coordinator');
INSERT INTO project_tasks (project_id, task_name, due_date, priority, completed, assigned_to) VALUES (1, 'Initial Architecture', '2024-02-15', 1, TRUE, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, priority, completed, assigned_to) VALUES (1, 'Database Schema', '2024-03-01', 1, FALSE, 1);
INSERT INTO project_tasks (project_id, task_name, due_date, priority, completed, assigned_to) VALUES (2, 'Market Research', '2024-03-15', 2, FALSE, 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN ssn_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hourly_billing NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN bug_ticket_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_members ADD COLUMN assigned_role_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN equipment_list TEXT;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN final_report_link TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN internet_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_url VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN printer_model VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_doc_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN air_quality_sensor_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN energy_consumption_kwh NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN stakeholder_contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN daily_standup_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE departments ADD COLUMN evacuation_plan_link TEXT;
ALTER TABLE projects ADD COLUMN q_target_met BOOLEAN;
ALTER TABLE project_members ADD COLUMN team_lead_assignment_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_override BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN visitor_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_location VARCHAR(255);
ALTER TABLE project_members ADD COLUMN equipment_assigned BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN career_path_id INTEGER;
ALTER TABLE departments ADD COLUMN meeting_room_id_primary INTEGER;
ALTER TABLE projects ADD COLUMN feedback_score_avg NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN performance_bonus_amount NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN client_approval_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN mentorship_partner_id INTEGER;
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE employees ADD COLUMN referral_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN comment_thread_id INTEGER;
ALTER TABLE employees ADD COLUMN bonus_tier VARCHAR(10);
ALTER TABLE departments ADD COLUMN accessibility_compliant BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_review_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type_code VARCHAR(10)