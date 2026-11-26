DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS dev_user_alpha;
DROP USER IF EXISTS dev_user_beta;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10) DEFAULT 'HQ',
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER DEFAULT 1,
    performance_rating SMALLINT DEFAULT 3
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status_flag CHAR(1) DEFAULT 'P',
    priority_level INTEGER DEFAULT 2
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(6, 2) DEFAULT 0.00
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT NOT NULL,
    created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50),
    assignment_start DATE DEFAULT CURRENT_DATE
);

CREATE USER dev_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON employees TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_alpha;

GRANT SELECT ON departments TO dev_user_beta;
GRANT SELECT ON employees TO dev_user_beta;
GRANT SELECT ON projects TO dev_user_beta;
GRANT SELECT ON tasks TO dev_user_beta;

ALTER TABLE employees ADD COLUMN middle_initial CHAR(1);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(15);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(50);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(15);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN reporting_to INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN remaining_vacation_days INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN skill_set_primary VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set_secondary VARCHAR(255);
ALTER TABLE employees ADD COLUMN language_spoken_primary VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken_secondary VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN alma_mater VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN total_years_experience INTEGER;
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN benefits_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_policy_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_laptop_serial VARCHAR(50);
ALTER TABLE employees ADD COLUMN company_mobile_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_meeting_time TIME;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN clearance_expiry_date DATE;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN union_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN contract_end_date DATE;
ALTER TABLE employees ADD COLUMN contract_renewal_date DATE;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergic_reactions TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN alternate_contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN alternate_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN review_notes TEXT;
ALTER TABLE employees ADD COLUMN approval_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE employees ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN data_migration_source VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_updated_by_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN record_version INTEGER DEFAULT 1;