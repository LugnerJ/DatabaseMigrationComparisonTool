DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS data_admin;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    office_phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    rating INTEGER,
    reviewer_comments TEXT,
    bonus_amount INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO data_admin;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN estimated_cost INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_achievement_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN growth_index INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN work_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN equipment_required VARCHAR(255);
INSERT INTO departments (name, location, budget, internal_code) VALUES ('IT', 'New York', 500000, 'IT-001');
INSERT INTO departments (name, location, budget, internal_code) VALUES ('HR', 'Chicago', 200000, 'HR-002');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('John', 'Doe', 'john@example.com', '2020-01-01', 'Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane@example.com', '2021-05-15', 'Manager');
INSERT INTO projects (project_name, status, priority_level) VALUES ('Alpha', 'Started', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Beta', 'Pending', 2);
INSERT INTO employee_performance (employee_id, rating) VALUES (1, 5);
INSERT INTO employee_performance (employee_id, rating) VALUES (2, 4);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (employee_id, project_id, hours_allocated) VALUES (2, 2, 20);
ALTER TABLE departments ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employee_performance ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN evacuation_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_partner VARCHAR(255);
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_standard_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN signoff_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN career_path_plan TEXT;
ALTER TABLE employee_performance ADD COLUMN strengths TEXT;
ALTER TABLE employee_performance ADD COLUMN weaknesses TEXT;
ALTER TABLE employee_performance ADD COLUMN core_value_alignment INTEGER;
ALTER TABLE employee_performance ADD COLUMN potential_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_token VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN override_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN hardware_uuid VARCHAR(100);
COMMIT;