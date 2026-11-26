DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code INT,
    manager_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INT REFERENCES departments(id),
    salary INT,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INT,
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES employees(id),
    budget_allocated INT,
    phase VARCHAR(50),
    client_name VARCHAR(255),
    internal_notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    due_date TIMESTAMP,
    completion_percentage INT,
    task_priority INT,
    is_blocked BOOLEAN DEFAULT FALSE,
    comments TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location_code, description) VALUES ('Engineering', 500000, 101, 'Core product development');
INSERT INTO departments (name, budget, location_code, description) VALUES ('Sales', 250000, 102, 'Customer acquisition');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 105000, 'Engineering Manager');
INSERT INTO projects (title, status, priority, owner_id, budget_allocated) VALUES ('Migration Alpha', 'In Progress', 1, 2, 50000);
INSERT INTO project_members (project_id, employee_id, role_description, is_lead) VALUES (1, 1, 'Lead Developer', FALSE);
INSERT INTO project_tasks (project_id, title, assigned_to, completion_percentage, task_priority) VALUES (1, 'Schema Design', 1, 80, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, completion_percentage, task_priority) VALUES (1, 'User Auth', 1, 20, 2);

ALTER TABLE departments ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN region_id INT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN kpi_goal TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_tasks ADD COLUMN review_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN building_number INT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN department_proxy BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(10);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE project_members ADD COLUMN external_contributor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN elevator_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN meeting_room_count INT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN testing_phase_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_members ADD COLUMN last_contribution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE departments ADD COLUMN secondary_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN safety_rating INT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN public_access_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN milestone_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN heating_system_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN library_card_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50)