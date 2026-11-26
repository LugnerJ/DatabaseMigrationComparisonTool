DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS analyst_user;

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE employee_performance (
    perf_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building A', 100000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 'active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 92000, 'active');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000, 'active');

INSERT INTO projects (title, start_date, end_date, priority, manager_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, start_date, end_date, priority, manager_id) VALUES ('Beta Migration', '2023-06-01', '2024-06-01', 2, 2);

INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (1, '2023-12-01', 5, 'Excellent performance');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (2, '2023-12-01', 4, 'Very good technical skills');
INSERT INTO employee_performance (emp_id, review_date, rating, comments) VALUES (3, '2023-12-01', 3, 'Meeting expectations');

INSERT INTO project_assignments (proj_id, emp_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', '2023-01-02');
INSERT INTO project_assignments (proj_id, emp_id, role_description, assigned_date) VALUES (1, 2, 'Senior Developer', '2023-01-05');
INSERT INTO project_assignments (proj_id, emp_id, role_description, assigned_date) VALUES (2, 3, 'Sales Lead', '2023-06-10');

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employee_performance ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_date DATE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN target_met BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employees ADD COLUMN office_seat VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE departments ADD COLUMN weekly_meeting_day VARCHAR(10);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN bonus_eligible BOOLEAN;
ALTER TABLE departments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN jira_ticket_prefix VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN peer_review_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE departments ADD COLUMN building_wing VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN appraisal_cycle VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_it_support VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN training_requested BOOLEAN;
ALTER TABLE departments ADD COLUMN zone_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN project_impact_rating INTEGER;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(30);
ALTER TABLE employee_performance ADD COLUMN competency_score NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE employees ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN management_potential_score INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_contact VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN remote_work_compatibility BOOLEAN;
ALTER TABLE departments ADD COLUMN color_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN work_from_home_allowance NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN future_goals TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN archivation_status VARCHAR(20);
ALTER TABLE employee_performance ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN virtual_meeting_room_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN primary_skill_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN lateral_move_interest BOOLEAN;
ALTER TABLE departments ADD COLUMN sub_unit_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_leader_notes TEXT;
ALTER TABLE employee_performance ADD COLUMN coaching_mentoring_status VARCHAR(20)