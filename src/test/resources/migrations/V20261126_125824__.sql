DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS regions;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    geo_coordinates_lat FLOAT NOT NULL,
    geo_coordinates_long FLOAT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    region_id INTEGER NOT NULL REFERENCES regions(region_id),
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    postal_code VARCHAR(20),
    city VARCHAR(100) NOT NULL,
    capacity INTEGER NOT NULL DEFAULT 0,
    is_headquarters BOOLEAN DEFAULT FALSE
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    location_id INTEGER REFERENCES office_locations(location_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    cost_center_code VARCHAR(20) NOT NULL,
    manager_employee_id INTEGER
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER NOT NULL,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL,
    priority_level INTEGER NOT NULL,
    total_budget NUMERIC(15, 2),
    client_name VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE
);
INSERT INTO regions (region_name, country_code, geo_coordinates_lat, geo_coordinates_long) VALUES ('North America', 'US', 37.0902, -95.7129);
INSERT INTO office_locations (region_id, address_line_1, city, capacity) VALUES (1, '123 Main St', 'New York', 500);
INSERT INTO departments (location_id, dept_name, budget, cost_center_code) VALUES (1, 'Engineering', 5000000.00, 'ENG-001');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN stackoverflow_id INTEGER;
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_board_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN confluence_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN next_audit_date DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN finance_approval_date DATE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN warranty_expiry DATE;
ALTER TABLE projects ADD COLUMN is_capitalized BOOLEAN;
ALTER TABLE projects ADD COLUMN depreciation_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_comment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_edited_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20)