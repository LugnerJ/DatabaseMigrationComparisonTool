DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10) UNIQUE,
    description TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    emergency_contact_name VARCHAR(255)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    client_name VARCHAR(255),
    budget_allocated INTEGER,
    is_internal BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    record_id INTEGER,
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE,
    role_description TEXT,
    allocation_percentage INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON tasks TO admin_user;
GRANT ALL PRIVILEGES ON task_comments TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(100);
ALTER TABLE employees ADD COLUMN highest_degree_earned VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN professional_certifications TEXT;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN remaining_vacation_days INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_laptop_model VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN volunteer_hours INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating_average NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN tenure_in_months INTEGER;
ALTER TABLE employees ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(100);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size NUMERIC(4, 1);
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN citizenship_country VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE employees ADD COLUMN military_service_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN personal_website_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN microsoft_teams_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20)