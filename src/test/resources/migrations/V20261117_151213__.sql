DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    cost_center_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    region_id INTEGER,
    security_clearance_level INTEGER,
    audit_log_id INTEGER,
    contact_email VARCHAR(255),
    office_floor INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    emergency_contact_phone VARCHAR(50),
    tax_id_number VARCHAR(50),
    performance_score DECIMAL(3,2),
    last_login_date TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority INTEGER,
    total_budget INTEGER,
    description TEXT,
    milestone_count INTEGER,
    project_code VARCHAR(20),
    is_confidential BOOLEAN DEFAULT FALSE,
    risk_assessment_score INTEGER,
    current_phase_name VARCHAR(100)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level VARCHAR(20),
    priority_order INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    notes TEXT,
    created_by_user VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    attachment_path VARCHAR(500),
    reaction_count INTEGER DEFAULT 0,
    is_pinned BOOLEAN DEFAULT FALSE,
    revision_number INTEGER,
    flagged_for_review BOOLEAN DEFAULT FALSE,
    edited_at TIMESTAMP,
    original_author_id INTEGER,
    ip_address_origin VARCHAR(45)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    billing_rate_multiplier DECIMAL(5,2),
    contract_type VARCHAR(50),
    is_remote BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER,
    assignment_notes TEXT,
    creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_level_code INTEGER;
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_contribution_rate DECIMAL(5,2);
ALTER TABLE employees ADD COLUMN company_car_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN cloud_storage_limit_gb INTEGER;
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_health_insurance BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN has_life_insurance BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_leave_hours INTEGER;
ALTER TABLE employees ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN bonus_eligibility_percentage DECIMAL(5,2);
ALTER TABLE employees ADD COLUMN last_review_score INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN talent_pool_rank INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN buddy_id INTEGER;
ALTER TABLE employees ADD COLUMN is_fully_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_office_allowance_amount INTEGER;
ALTER TABLE employees ADD COLUMN has_signed_nda BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN has_signed_ip_agreement BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_background_check_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_in_current_role INTEGER;
ALTER TABLE employees ADD COLUMN previous_company_name VARCHAR(255)