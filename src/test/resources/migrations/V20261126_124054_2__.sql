DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit INTEGER,
    priority_level INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline DATE,
    is_completed BOOLEAN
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
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT ON employees TO project_lead;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_lead;
GRANT SELECT, INSERT ON employee_performance TO hr_manager;
GRANT SELECT ON employee_performance TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 70000, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_limit, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 100000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_limit, priority_level) VALUES (502, 'Security Audit', '2024-02-01', '2024-06-01', 50000, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed) VALUES (1001, 501, 'Setup Database', 101, '2024-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, deadline, is_completed) VALUES (1002, 501, 'API Integration', 102, '2024-04-15', FALSE);
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2001, 101, '2023-12-01', 5, 'Excellent performance.');
INSERT INTO employee_performance (performance_id, emp_id, review_date, rating, comments) VALUES (2002, 102, '2023-12-01', 4, 'Strong results.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (3001, 501, 101, 'Lead Architect', 160);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (3002, 501, 102, 'Developer', 120);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employee_performance ADD COLUMN bonus_amount INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN milestone_indicator BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN feedback_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE employees ADD COLUMN department_head_access BOOLEAN;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN career_path_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN billable_hours INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(200);
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contractual_rate INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_performance ADD COLUMN promotion_readiness_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_priority INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE departments ADD COLUMN environmental_rating INTEGER;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_notes TEXT;
ALTER TABLE employees ADD COLUMN home_office_allowance BOOLEAN;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employee_performance ADD COLUMN self_assessment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE departments ADD COLUMN safety_clearance_level INTEGER;
ALTER TABLE employee_performance ADD COLUMN goals_for_next_period TEXT;
ALTER TABLE project_assignments ADD COLUMN time_off_taken INTEGER;
ALTER TABLE employees ADD COLUMN medical_clearance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN energy_consumption_index INTEGER;
ALTER TABLE employee_performance ADD COLUMN performance_improvement_plan BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN attendance_rate INTEGER;
ALTER TABLE employees ADD COLUMN security_badge_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE departments ADD COLUMN accessibility_score INTEGER;
ALTER TABLE employee_performance ADD COLUMN potential_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_pass BOOLEAN;
ALTER TABLE departments ADD COLUMN network_bandwidth_limit INTEGER;
ALTER TABLE employee_performance ADD COLUMN salary_adjustment_proposal INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_count INTEGER