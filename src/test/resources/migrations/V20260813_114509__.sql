DROP TABLE IF EXISTS system_activity_log;
DROP TABLE IF EXISTS review_records;
DROP TABLE IF EXISTS active_initiatives;
DROP TABLE IF EXISTS organizational_units;
DROP TABLE IF EXISTS staff_directory;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reporting_user;

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizational_units (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    office_location VARCHAR(100),
    manager_name VARCHAR(100),
    department_code VARCHAR(10),
    is_remote BOOLEAN DEFAULT FALSE,
    internal_email VARCHAR(100),
    dept_category VARCHAR(50)
);

CREATE TABLE staff_directory (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    dept_id INTEGER REFERENCES organizational_units(dept_id),
    middle_name VARCHAR(50),
    phone_number VARCHAR(20),
    address TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    employment_type VARCHAR(20) DEFAULT 'Full-time'
);

CREATE TABLE active_initiatives (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES organizational_units(dept_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level VARCHAR(20) DEFAULT 'Medium',
    budget_allocated NUMERIC(15, 2),
    lead_engineer_id INTEGER,
    meeting_frequency VARCHAR(20),
    project_notes TEXT,
    category VARCHAR(50)
);

CREATE TABLE review_records (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES staff_directory(emp_id),
    review_date DATE,
    performance_score INTEGER DEFAULT 0,
    comments TEXT,
    reviewer_id INTEGER,
    next_review_date DATE,
    training_recommendations TEXT,
    goal_achievement_percentage NUMERIC(5, 2),
    peer_feedback_summary TEXT,
    improvement_areas TEXT
);

CREATE TABLE system_activity_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(50),
    ip_address VARCHAR(45),
    request_id UUID,
    application_version VARCHAR(20),
    server_hostname VARCHAR(100),
    process_id INTEGER,
    environment_name VARCHAR(20) DEFAULT 'Production'
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO organizational_units (dept_name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO organizational_units (dept_name, budget) VALUES ('Human Resources', 1000000.00);
INSERT INTO staff_directory (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000.00, 1);
INSERT INTO active_initiatives (project_name, dept_id, start_date, project_status) VALUES ('Cloud Migration', 1, '2023-01-01', 'In Progress');
INSERT INTO review_records (emp_id, review_date, performance_score, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO system_activity_log (table_name, action_type, username) VALUES ('staff_directory', 'INSERT', 'admin_user');

ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE staff_directory ADD COLUMN linkedin_url TEXT;
ALTER TABLE staff_directory ADD COLUMN social_security_hash VARCHAR(256);
ALTER TABLE staff_directory ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE staff_directory ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE organizational_units ADD COLUMN region_id INTEGER;
ALTER TABLE organizational_units ADD COLUMN headquarters_address TEXT;
ALTER TABLE organizational_units ADD COLUMN total_staff_count INTEGER;
ALTER TABLE organizational_units ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE organizational_units ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE active_initiatives ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE active_initiatives ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE active_initiatives ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE active_initiatives ADD COLUMN resource_requirements TEXT;
ALTER TABLE active_initiatives ADD COLUMN delivery_milestones TEXT;
ALTER TABLE review_records ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE review_records ADD COLUMN manager_id INTEGER;
ALTER TABLE review_records ADD COLUMN project_contributions TEXT;
ALTER TABLE review_records ADD COLUMN leadership_potential_score INTEGER;
ALTER TABLE review_records ADD COLUMN key_strengths TEXT;
ALTER TABLE system_activity_log ADD COLUMN duration_ms INTEGER;
ALTER TABLE system_activity_log ADD COLUMN session_token VARCHAR(255);
ALTER TABLE system_activity_log ADD COLUMN raw_query_hash VARCHAR(64);
ALTER TABLE system_activity_log ADD COLUMN client_browser VARCHAR(100);
ALTER TABLE system_activity_log ADD COLUMN user_agent TEXT;