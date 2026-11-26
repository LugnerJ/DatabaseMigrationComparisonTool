DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS data_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_phone VARCHAR(20)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    bonus_eligible BOOLEAN,
    performance_goal VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    role_description TEXT,
    allocated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE ROLE data_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON employee_performance TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT analyst_role TO data_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'Alice Smith');
INSERT INTO departments VALUES (2, 'Sales', 'Building B', 200000.00, CURRENT_TIMESTAMP, 'Bob Jones');
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP, 'Charlie Brown');
INSERT INTO departments VALUES (4, 'Marketing', 'Building A', 150000.00, CURRENT_TIMESTAMP, 'Diana Prince');
INSERT INTO departments VALUES (5, 'Support', 'Building D', 75000.00, CURRENT_TIMESTAMP, 'Edward Norton');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 1, TRUE, 'Dev', '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000, 1, TRUE, 'Lead Dev', '555-0102');
INSERT INTO employees VALUES (103, 'Sam', 'Wilson', 's.wilson@company.com', '2019-11-05', 70000, 2, TRUE, 'Sales Rep', '555-0103');
INSERT INTO employees VALUES (104, 'Lucy', 'Liu', 'l.liu@company.com', '2022-07-19', 65000, 3, TRUE, 'HR Generalist', '555-0104');
INSERT INTO employees VALUES (105, 'Mark', 'Zuck', 'm.zuck@company.com', '2018-05-12', 120000, 1, TRUE, 'CTO', '555-0105');

INSERT INTO employee_performance VALUES (1, 101, '2023-01-01', 5, 'Great performance', 105, TRUE, 'Reduce bug rate');
INSERT INTO employee_performance VALUES (2, 102, '2023-01-01', 4, 'Very good', 105, TRUE, 'Improve documentation');
INSERT INTO employee_performance VALUES (3, 103, '2023-02-01', 3, 'Average', 102, FALSE, 'Increase sales volume');
INSERT INTO employee_performance VALUES (4, 104, '2023-02-01', 5, 'Exceptional', 101, TRUE, 'Streamline hiring');

INSERT INTO project_assignments VALUES (1, 101, 'Alpha', '2023-01-01', '2023-12-31', 'Developer', 40, FALSE);
INSERT INTO project_assignments VALUES (2, 102, 'Beta', '2023-02-01', '2023-11-30', 'Lead', 40, FALSE);
INSERT INTO project_assignments VALUES (3, 103, 'Gamma', '2023-03-01', '2023-09-30', 'Sales', 20, FALSE);
INSERT INTO project_assignments VALUES (4, 101, 'Delta', '2023-06-01', '2024-06-01', 'DevOps', 30, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_address TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_currency VARCHAR(10);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_certifications TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN military_service_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN smoker_status BOOLEAN;
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE employees ADD COLUMN linked_in_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN alternative_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(50);
ALTER TABLE employees ADD COLUMN religion VARCHAR(50);
ALTER TABLE employees ADD COLUMN political_affiliation VARCHAR(50);
ALTER TABLE employees ADD COLUMN membership_orgs TEXT;
ALTER TABLE employees ADD COLUMN awards TEXT;
ALTER TABLE employees ADD COLUMN publications TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN deleted_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN updated_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE employees ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN activation_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE employees ADD COLUMN password_reset_expires TIMESTAMP;
ALTER TABLE employees ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN two_factor_secret VARCHAR(255);
ALTER TABLE employees ADD COLUMN backup_codes TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN signature_image_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN signature_text TEXT;
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN tertiary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN availability_start_time TIME;
ALTER TABLE employees ADD COLUMN availability_end_time TIME;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employees ADD COLUMN locale VARCHAR(20);
ALTER TABLE employees ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN sms_notifications_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN push_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN font_size_preference INTEGER;
ALTER TABLE employees ADD COLUMN layout_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN dashboard_widgets TEXT;
ALTER TABLE employees ADD COLUMN favorite_projects TEXT;
ALTER TABLE employees ADD COLUMN watched_repos TEXT;
ALTER TABLE employees ADD COLUMN starred_items TEXT;
ALTER TABLE employees ADD COLUMN bookmarked_links TEXT;
ALTER TABLE employees ADD COLUMN internal_wiki_contributions TEXT;
ALTER TABLE employees ADD COLUMN chat_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN away_message VARCHAR(255);
ALTER TABLE employees ADD COLUMN status_emoji VARCHAR(10);
ALTER TABLE employees ADD COLUMN profile_visibility VARCHAR(50);
ALTER TABLE employees ADD COLUMN search_index_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN mailing_list_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN newsletter_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN survey_participation_opt_in BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN referral_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN invite_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN reputation_score INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN karma_points INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN badge_ids TEXT;
ALTER TABLE employees ADD COLUMN last_session_id VARCHAR(255);
ALTER TABLE employees ADD COLUMN browser_fingerprint VARCHAR(500);
ALTER TABLE employees ADD COLUMN device_id VARCHAR(255);
ALTER TABLE employees ADD COLUMN platform VARCHAR(50);
ALTER TABLE employees ADD COLUMN operating_system VARCHAR(50);
ALTER TABLE employees ADD COLUMN screen_resolution VARCHAR(20)