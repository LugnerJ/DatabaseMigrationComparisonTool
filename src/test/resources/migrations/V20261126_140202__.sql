DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS organizational_units;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS application_settings;
DROP USER IF EXISTS admin_svc;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS data_entry_clerk;

CREATE TABLE application_settings (
    setting_id SERIAL PRIMARY KEY,
    setting_key VARCHAR(255) NOT NULL,
    setting_value TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE organizational_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(100) NOT NULL,
    parent_unit_id INT,
    hierarchy_level INT,
    location_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    unit_id INT REFERENCES organizational_units(unit_id),
    resource_name VARCHAR(200),
    capacity INT,
    maintenance_date DATE,
    notes TEXT
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INT,
    unit_id INT REFERENCES organizational_units(unit_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee_details(employee_id),
    role_title VARCHAR(50),
    join_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    member_id INT REFERENCES project_members(member_id),
    task_description TEXT,
    priority_level INT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    resource_id INT REFERENCES department_resources(resource_id),
    allocation_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    log_level VARCHAR(10),
    component_name VARCHAR(50),
    message_content TEXT
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    user_identifier VARCHAR(100),
    action_performed VARCHAR(255),
    affected_table VARCHAR(50),
    timestamp_recorded TIMESTAMP
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    login_time TIMESTAMP,
    ip_address VARCHAR(45),
    is_valid BOOLEAN
);

CREATE USER admin_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_svc;
GRANT SELECT ON application_settings, organizational_units, employee_details, project_members TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON project_tasks, project_assignments, system_logs TO data_entry_clerk;

INSERT INTO application_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('timeout_seconds', '300');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('maintenance_mode', 'false');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('log_rotation_days', '7');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('environment_name', 'production');
INSERT INTO application_settings (setting_key, setting_value) VALUES ('enable_analytics', 'true');

INSERT INTO organizational_units (unit_name, hierarchy_level, location_code) VALUES ('Engineering', 1, 'US-NY');
INSERT INTO organizational_units (unit_name, hierarchy_level, location_code) VALUES ('HR', 1, 'US-CA');
INSERT INTO organizational_units (unit_name, hierarchy_level, location_code) VALUES ('Marketing', 1, 'UK-LN');
INSERT INTO organizational_units (unit_name, hierarchy_level, location_code) VALUES ('Backend Team', 2, 'US-NY');
INSERT INTO organizational_units (unit_name, hierarchy_level, location_code) VALUES ('Frontend Team', 2, 'US-NY');

INSERT INTO employee_details (first_name, last_name, email, hire_date, salary_grade, unit_id) VALUES ('John', 'Doe', 'j.doe@example.com', '2020-01-15', 5, 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary_grade, unit_id) VALUES ('Jane', 'Smith', 'jane.s@example.com', '2019-03-22', 7, 2);
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary_grade, unit_id) VALUES ('Alice', 'Brown', 'a.brown@example.com', '2021-06-10', 4, 3);
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary_grade, unit_id) VALUES ('Bob', 'White', 'b.white@example.com', '2022-09-01', 6, 4);
INSERT INTO employee_details (first_name, last_name, email, hire_date, salary_grade, unit_id) VALUES ('Charlie', 'Green', 'c.green@example.com', '2023-02-14', 3, 5);

INSERT INTO system_logs (log_level, component_name, message_content) VALUES ('INFO', 'AUTH', 'User login successful');
INSERT INTO system_logs (log_level, component_name, message_content) VALUES ('WARN', 'DB', 'High latency detected');
INSERT INTO system_logs (log_level, component_name, message_content) VALUES ('ERROR', 'API', 'Gateway timeout');
INSERT INTO system_logs (log_level, component_name, message_content) VALUES ('INFO', 'BATCH', 'Nightly job completed');
INSERT INTO system_logs (log_level, component_name, message_content) VALUES ('DEBUG', 'UI', 'Rendering component details');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN office_floor INT;
ALTER TABLE employee_details ADD COLUMN parking_spot VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN dietary_preferences TEXT;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN last_promotion_date DATE;
ALTER TABLE employee_details ADD COLUMN annual_leave_days INT;
ALTER TABLE employee_details ADD COLUMN probation_end_date DATE;
ALTER TABLE employee_details ADD COLUMN termination_date DATE;