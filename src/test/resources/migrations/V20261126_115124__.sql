DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20)
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    resource_name VARCHAR(100),
    quantity INTEGER,
    last_maintenance DATE
);
CREATE TABLE employee_performance (
    performance_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assignment_start DATE
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON project_tasks TO staff_member;
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 70000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (5001, 'System Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (9001, 5001, 'Database Schema Design', 40, 35, 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, status) VALUES (9002, 5001, 'API Integration', 80, 0, 'PENDING');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_name, assignment_start) VALUES (1, 101, 5001, 'Lead', '2023-01-01');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (1, 101, '2023-06-01', 5, 'Excellent performance');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, last_maintenance) VALUES (1, 1, 'Server Rack', 5, '2023-05-10');
INSERT INTO department_resources (resource_id, dept_id, resource_name, quantity, last_maintenance) VALUES (2, 2, 'Design Tablet', 10, '2023-04-15');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_feedback TEXT;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_requirements TEXT;
ALTER TABLE employee_performance ADD COLUMN career_path_plan TEXT;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN supplier_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN core_business_hours_start TIME;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employee_performance ADD COLUMN is_manager_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN bonus_amount NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE department_resources ADD COLUMN current_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level_code INTEGER;
ALTER TABLE departments ADD COLUMN department_vision TEXT;
ALTER TABLE departments ADD COLUMN logo_url TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN mentoring_hours INTEGER;
ALTER TABLE employee_performance ADD COLUMN project_impact_score INTEGER;
ALTER TABLE department_resources ADD COLUMN storage_location VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN approval_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN core_competency_score INTEGER;
ALTER TABLE department_resources ADD COLUMN status_code VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN acquisition_cost NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE departments ADD COLUMN access_badge_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_title_formal VARCHAR(100);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN potential_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN leadership_skill_score INTEGER;
ALTER TABLE department_resources ADD COLUMN asset_tag_id VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN depreciation_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_allocation_key VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE employee_performance ADD COLUMN performance_gap_analysis TEXT;
ALTER TABLE employee_performance ADD COLUMN coaching_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN manual_version VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN is_shared_resource BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN location_preference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE