DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    department_id INTEGER
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(20),
    changed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details VARCHAR(500)
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN internal_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN access_level_score INTEGER;

ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE departments ADD COLUMN conference_room_count INTEGER;
ALTER TABLE departments ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN compliance_rating INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN ticket_system_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);

GRANT SELECT, INSERT, UPDATE ON employees TO service_user_alpha;
GRANT SELECT ON departments TO service_user_alpha;
GRANT SELECT, INSERT ON audit_logs TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user_beta;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user_beta;
GRANT SELECT ON employees TO service_user_beta;

INSERT INTO departments (name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 500000.00, 1);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Human Resources', 'Building B', 150000.00, 2);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Marketing', 'Building C', 300000.00, 3);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Sales', 'Building D', 450000.00, 4);
INSERT INTO departments (name, location, budget, manager_id) VALUES ('Finance', 'Building E', 200000.00, 5);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2);
INSERT INTO projects (name, priority, budget_allocated) VALUES ('Cloud Migration', 1, 100000.00);
INSERT INTO projects (name, priority, budget_allocated) VALUES ('AI Integration', 2, 250000.00);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO audit_logs (table_name, operation_type, changed_by, details) VALUES ('employees', 'INSERT', 'admin', 'Added new employee John Doe');