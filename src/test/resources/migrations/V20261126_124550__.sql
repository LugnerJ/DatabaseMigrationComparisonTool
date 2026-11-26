DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills VARCHAR(255),
    emergency_contact VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    priority INTEGER,
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 2000000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000, 1);
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 'Planning');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Database Setup', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'API Development', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Logo Design', 1, '2023-07-01');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Senior Developer');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percent NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN project_category VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN internal_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN daily_allocation_limit INTEGER;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN floor_capacity INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_web_page VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_certification_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN parent_company_division VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_catalog_category VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN gym_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN payroll_group_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_charter_file_path VARCHAR(500)