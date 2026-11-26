DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    department VARCHAR(100),
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    employee_id INTEGER,
    phone_number VARCHAR(50),
    fax_number VARCHAR(50),
    preferred_language VARCHAR(10),
    time_zone VARCHAR(100),
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    client_name VARCHAR(255),
    priority_level INTEGER,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    version_number INTEGER DEFAULT 1,
    project_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    category VARCHAR(100),
    labels TEXT[],
    sequence_order INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    access_level VARCHAR(50),
    notes TEXT,
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(512);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN reset_token_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_failed_login TIMESTAMP;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential_data_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN skills_list TEXT[];
ALTER TABLE project_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hardware_assigned VARCHAR(255);
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN background_check_date DATE;
ALTER TABLE project_members ADD COLUMN performance_rating_score INTEGER;
ALTER TABLE project_members ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_members ADD COLUMN professional_certifications TEXT[];
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN mentor_notes TEXT;
ALTER TABLE project_members ADD COLUMN peer_review_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN total_projects_completed INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN last_promotion_date DATE;
ALTER TABLE project_members ADD COLUMN salary_band VARCHAR(50);
ALTER TABLE project_members ADD COLUMN stock_options_granted INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN bonus_eligibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN annual_leave_days INTEGER DEFAULT 20;
ALTER TABLE project_members ADD COLUMN sick_leave_days INTEGER DEFAULT 10;
ALTER TABLE project_members ADD COLUMN personal_days INTEGER DEFAULT 3;
ALTER TABLE project_members ADD COLUMN insurance_provider VARCHAR(255);
ALTER TABLE project_members ADD COLUMN policy_number VARCHAR(100);
ALTER TABLE project_members ADD COLUMN dental_plan_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vision_plan_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN retirement_fund_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN union_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE project_members ADD COLUMN demographic_info_data TEXT;
ALTER TABLE project_members ADD COLUMN ethnicity_group VARCHAR(100);
ALTER TABLE project_members ADD COLUMN nationality VARCHAR(100);
ALTER TABLE project_members ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE project_members ADD COLUMN passport_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN driver_license_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_members ADD COLUMN allergies_notes TEXT;
ALTER TABLE project_members ADD COLUMN medical_conditions_info TEXT;
ALTER TABLE project_members ADD COLUMN emergency_medical_instructions TEXT;
ALTER TABLE project_members ADD COLUMN primary_physician_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN primary_physician_phone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN gym_membership_subsidized BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN canteen_allowance_amount NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN locker_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN fleet_vehicle_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN travel_preference_notes TEXT;
ALTER TABLE project_members ADD COLUMN flight_class_preference VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hotel_chain_preference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_members ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE project_members ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE project_members ADD COLUMN personal_website_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN social_media_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN github_profile_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN stackoverflow_profile_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN patent_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN publication_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN speaker_at_conferences_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN language_fluency_scores TEXT;
ALTER TABLE project_members ADD COLUMN academic_degree_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN graduation_year INTEGER;
ALTER TABLE project_members ADD COLUMN alma_mater_name VARCHAR(255)