DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_admin;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    floor_count INTEGER,
    has_parking BOOLEAN DEFAULT FALSE,
    square_footage DECIMAL(12, 2),
    last_renovated DATE,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    headcount_limit INTEGER
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER,
    funding_source VARCHAR(200),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    job_title VARCHAR(100),
    salary DECIMAL(12, 2),
    is_full_time BOOLEAN DEFAULT TRUE,
    address_line1 VARCHAR(255),
    phone_number VARCHAR(50),
    emergency_contact VARCHAR(255),
    access_level INTEGER
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    review_date DATE,
    technical_score DECIMAL(4, 2),
    communication_score DECIMAL(4, 2),
    leadership_score DECIMAL(4, 2),
    comments TEXT,
    reviewer_name VARCHAR(255),
    next_review_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employee_details(emp_id),
    project_id INTEGER REFERENCES company_projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    efficiency_rating DECIMAL(4, 2)
);

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employee_details TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT ON departments TO hr_manager;

GRANT SELECT, INSERT, UPDATE ON company_projects TO project_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_admin;
GRANT SELECT ON employee_details TO project_admin;

INSERT INTO office_locations VALUES (1, 'Main HQ', 'New York', 'USA', 15, TRUE, 50000.00, '2020-01-01', 'admin@hq.com');
INSERT INTO office_locations VALUES (2, 'Tech Hub', 'Berlin', 'Germany', 5, FALSE, 12000.00, '2022-05-10', 'dev@hub.com');
INSERT INTO departments VALUES (101, 'Engineering', 1, 5000000.00, TRUE, CURRENT_TIMESTAMP, 'Alice Smith', 50);
INSERT INTO departments VALUES (102, 'Marketing', 1, 2000000.00, TRUE, CURRENT_TIMESTAMP, 'Bob Jones', 20);
INSERT INTO company_projects VALUES (5001, 'Cloud Migration', 101, '2023-01-01', '2024-12-31', 'In Progress', 1, 'Tech Fund', FALSE);
INSERT INTO company_projects VALUES (5002, 'Q3 Campaign', 102, '2023-07-01', '2023-09-30', 'Planning', 2, 'Marketing Fund', FALSE);
INSERT INTO employee_details VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 101, '2020-02-15', 'Senior Dev', 120000.00, TRUE, '123 Maple St', '555-0101', 'Jane Doe', 3);
INSERT INTO employee_details VALUES (2, 'Sarah', 'Connor', 's.connor@corp.com', 101, '2021-06-20', 'Cloud Architect', 145000.00, TRUE, '456 Oak Ave', '555-0102', 'Kyle Reese', 3);
INSERT INTO employee_performance VALUES (9001, 1, '2023-01-10', 9.5, 8.0, 7.5, 'Excellent coder.', 'Manager A', '2024-01-10');
INSERT INTO employee_performance VALUES (9002, 2, '2023-02-15', 9.8, 9.0, 9.5, 'Top performer.', 'Manager A', '2024-02-15');
INSERT INTO project_assignments VALUES (10001, 1, 5001, 'Backend Lead', 40, '2023-01-01', '2024-12-31', TRUE, 9.0);
INSERT INTO project_assignments VALUES (10002, 2, 5001, 'System Architect', 40, '2023-01-01', '2024-12-31', FALSE, 9.5);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN current_timezone VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN remote_office_location VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN budget_estimate DECIMAL(15, 2);
ALTER TABLE company_projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE company_projects ADD COLUMN client_contact_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN project_manager_emp_id INTEGER;
ALTER TABLE company_projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE company_projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN project_tags TEXT;
ALTER TABLE company_projects ADD COLUMN architectural_style VARCHAR(100);
ALTER TABLE company_projects ADD COLUMN internal_rate_of_return DECIMAL(5, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_hours_start TIME;
ALTER TABLE departments ADD COLUMN office_hours_end TIME;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_first BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN quarterly_review_month INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN is_hub BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN has_gym BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN has_cafeteria BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE office_locations ADD COLUMN emergency_exit_plan_url VARCHAR(500);
ALTER TABLE office_locations ADD COLUMN reception_phone_number VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN visitor_parking_spots INTEGER;
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE office_locations ADD COLUMN climate_control_type VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN self_assessment_rating DECIMAL(4, 2);
ALTER TABLE employee_performance ADD COLUMN goals_met_percentage DECIMAL(5, 2);
ALTER TABLE employee_performance ADD COLUMN is_promotion_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN manager_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN professional_development_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN project_impact_rating DECIMAL(4, 2);
ALTER TABLE employee_performance ADD COLUMN team_player_rating DECIMAL(4, 2);
ALTER TABLE employee_performance ADD COLUMN time_management_rating DECIMAL(4, 2);
ALTER TABLE project_assignments ADD COLUMN work_from_home_percentage DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN client_feedback_score DECIMAL(4, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_hours_accrued DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN tools_used VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN blockers_reported TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_utilization_percent DECIMAL(5, 2);
ALTER TABLE project_assignments ADD COLUMN is_billable_to_client BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN task_complexity_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN dependency_on_external_team BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN knowledge_transfer_completed BOOLEAN DEFAULT FALSE;
COMMIT;