DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS locations;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS hr_admin_user;
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE locations (
    location_id INTEGER PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    latitude NUMERIC(10, 8),
    longitude NUMERIC(11, 8),
    region VARCHAR(50),
    timezone VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    department_type VARCHAR(50),
    established_date DATE,
    cost_center_code VARCHAR(20),
    is_operational BOOLEAN DEFAULT TRUE,
    last_audit_date TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER,
    employment_status VARCHAR(20),
    date_of_birth DATE,
    ssn_hash VARCHAR(64),
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(30),
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    project_manager_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    milestone_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100),
    hours_allocated NUMERIC(8, 2),
    start_assignment DATE,
    end_assignment DATE,
    is_billable BOOLEAN DEFAULT TRUE,
    assignment_status VARCHAR(20),
    notes TEXT
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating INTEGER,
    manager_comments TEXT,
    self_assessment TEXT,
    key_achievements TEXT,
    areas_for_improvement TEXT,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    is_finalized BOOLEAN DEFAULT FALSE
);
GRANT SELECT ON locations TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON employee_performance TO data_analyst_user;
GRANT ALL PRIVILEGES ON locations TO hr_admin_user;
GRANT ALL PRIVILEGES ON departments TO hr_admin_user;
GRANT ALL PRIVILEGES ON employees TO hr_admin_user;
GRANT ALL PRIVILEGES ON projects TO hr_admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO hr_admin_user;
GRANT ALL PRIVILEGES ON employee_performance TO hr_admin_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN veteran_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE departments ADD COLUMN conference_room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN public_facing_email VARCHAR(150);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN client_contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN vendor_dependencies TEXT;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN jira_ticket_link VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_goals TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_readiness_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN salary_adjustment_recommendation NUMERIC(12, 2);
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(12, 2);
ALTER TABLE employee_performance ADD COLUMN bonus_currency VARCHAR(5);
ALTER TABLE employee_performance ADD COLUMN meeting_duration_minutes INTEGER;
ALTER TABLE employee_performance ADD COLUMN video_recording_url VARCHAR(255);
ALTER TABLE locations ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE locations ADD COLUMN has_parking BOOLEAN DEFAULT TRUE;
ALTER TABLE locations ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE locations ADD COLUMN cafeteria_available BOOLEAN DEFAULT TRUE;
ALTER TABLE locations ADD COLUMN building_access_code VARCHAR(20)