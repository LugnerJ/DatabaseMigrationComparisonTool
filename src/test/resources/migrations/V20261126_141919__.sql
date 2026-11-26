DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    budget NUMERIC(15, 2),
    location_id INTEGER,
    active BOOLEAN DEFAULT TRUE,
    is_headquarters BOOLEAN DEFAULT FALSE,
    manager_name VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    role_title VARCHAR(100),
    is_contractor BOOLEAN DEFAULT FALSE,
    emergency_contact VARCHAR(100),
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(50),
    bank_account_number VARCHAR(50),
    date_of_birth DATE,
    years_of_experience INTEGER DEFAULT 0,
    performance_rating INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    project_lead_id INTEGER REFERENCES employees(id),
    client_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    notes TEXT,
    tag_list VARCHAR(500),
    status_label VARCHAR(50),
    internal_code VARCHAR(50) UNIQUE,
    funding_source VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    complexity_level INTEGER,
    task_description TEXT,
    priority_order INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INTEGER REFERENCES employees(id),
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building_id INTEGER;
ALTER TABLE employees ADD COLUMN shift_start_time TIME;
ALTER TABLE employees ADD COLUMN shift_end_time TIME;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN progress_indicator NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN server_cluster_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_window_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(200);
ALTER TABLE projects ADD COLUMN secondary_tech_stack VARCHAR(200);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);

ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notification_email_list TEXT;
ALTER TABLE project_tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN requires_manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail_id UUID;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);

ALTER TABLE departments ADD COLUMN regional_director_id INTEGER;
ALTER TABLE departments ADD COLUMN office_floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN canteen_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN company_car_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_wiki_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN expense_approval_limit NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN organizational_unit_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN time_zone_offset VARCHAR(10);