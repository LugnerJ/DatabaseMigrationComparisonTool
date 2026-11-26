DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT manager_role, analyst_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 200000, 'Paris');
INSERT INTO departments (name, budget, location) VALUES ('IT Operations', 600000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 800000, 'Zurich');
INSERT INTO departments (name, budget, location) VALUES ('Customer Support', 200000, 'Dublin');
INSERT INTO departments (name, budget, location) VALUES ('Product', 450000, 'Seattle');

INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 88000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 75000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (3, 'David White', 'david@company.com', 82000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (4, 'Eve Black', 'eve@company.com', 68000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (5, 'Frank Green', 'frank@company.com', 92000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (7, 'Grace Hall', 'grace@company.com', 98000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (8, 'Hank Hill', 'hank@company.com', 105000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (10, 'Ivy Lane', 'ivy@company.com', 89000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Jack Frost', 'jack@company.com', 91000);

INSERT INTO projects (department_id, name, status) VALUES (1, 'Cloud Migration', 'Active');
INSERT INTO projects (department_id, name, status) VALUES (2, 'Brand Campaign', 'Planning');
INSERT INTO projects (department_id, name, status) VALUES (10, 'Mobile App', 'Active');
INSERT INTO projects (department_id, name, status) VALUES (7, 'Security Audit', 'Review');
INSERT INTO projects (department_id, name, status) VALUES (8, 'AI Research', 'Active');

INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup AWS', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Database Migration', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (3, 9, 'Design UI', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (5, 8, 'Data Analysis', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, priority) VALUES (4, 7, 'Firewall Policy', 1);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE employees ALTER COLUMN full_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN project_contribution_score INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_members ADD COLUMN join_date DATE;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance INTEGER;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE project_members ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN primary_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN status_update TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN quarterly_bonus_pool NUMERIC(12,2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_members ADD COLUMN project_role_id INTEGER;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN disciplinary_record_id INTEGER;
ALTER TABLE departments ADD COLUMN iso_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE employees ADD COLUMN working_hours_start TIME;
ALTER TABLE projects ADD COLUMN project_manager_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN sign_off_by_id INTEGER;
ALTER TABLE project_members ADD COLUMN last_performance_review_date DATE;
ALTER TABLE departments ADD COLUMN contact_extension INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN next_review_date DATE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN legacy_system_migration BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN current_project_assignment_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN bug_report_id INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE employees ADD COLUMN medical_insurance_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN inventory_id_range VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_user_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN work_hours_preference INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_monitored BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN urgency_level INTEGER;
ALTER TABLE project_members ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE departments ADD COLUMN furniture_asset_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE project_members ADD COLUMN equipment_id_list TEXT;
ALTER TABLE departments ADD COLUMN vpn_subnet_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN bio_id_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_control_check_id INTEGER;
ALTER TABLE project_members ADD COLUMN internal_notes TEXT