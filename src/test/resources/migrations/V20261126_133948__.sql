DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Berlin', 2500000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 95000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2021-06-10', 70000, 2);

INSERT INTO projects (title, description, start_date, status, owner_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (title, description, start_date, status, owner_id) VALUES ('Employee Portal', 'New HR internal portal', '2023-05-15', 'Planned', 3);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'DevOps Engineer');

INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup AWS environment', 1, '2023-02-01', 40);
INSERT INTO project_tasks (project_id, title, assigned_to, due_date, estimated_hours) VALUES (1, 'Data Backup', 2, '2023-02-15', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN open_hours_start TIME;
ALTER TABLE departments ADD COLUMN open_hours_end TIME;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN sprint_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN roi_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN energy_efficiency_class VARCHAR(10);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN legal_status VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN escalation_point_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN work_zone_id INTEGER;
ALTER TABLE departments ADD COLUMN parking_available BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tenure_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN branding_template_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE departments ADD COLUMN access_card_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_history TEXT;
ALTER TABLE projects ADD COLUMN theme_color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN task_template_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_restrictions_mask INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE departments ADD COLUMN water_utility_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN global_id_hash VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN visitor_policy_text TEXT;
ALTER TABLE employees ADD COLUMN signature_file_path TEXT;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE departments ADD COLUMN waste_management_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE projects ADD COLUMN sensitivity_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50)