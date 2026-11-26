DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    status VARCHAR(20),
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE,
    role_name VARCHAR(50)
);
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (1, 'Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (2, 'Marketing', 'MKT', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (3, 'HR', 'HR', 'Building C');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000.00);
INSERT INTO projects (proj_id, proj_name, budget, start_date, end_date, manager_id) VALUES (101, 'Migration Project', 500000.00, '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, status, estimated_hours) VALUES (1, 101, 'Database Schema Design', 1, 'Completed', 40);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, status, estimated_hours) VALUES (2, 101, 'Data Migration Scripting', 1, 'In Progress', 80);
INSERT INTO project_tasks (task_id, proj_id, task_description, priority, status, estimated_hours) VALUES (3, 101, 'Performance Tuning', 2, 'Pending', 60);
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (1, 1, 1, '2023-01-05', 'Lead');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date, role_name) VALUES (2, 2, 2, '2023-02-10', 'Developer');
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to_team VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN review_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_time TIME;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN end_time TIME;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(50);
ALTER TABLE departments ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_owner VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_bracket VARCHAR(10);
ALTER TABLE projects ADD COLUMN risks_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN vendor_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN daily_standup_notes TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN certificate_list TEXT;
ALTER TABLE projects ADD COLUMN delivery_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tech_stack VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN equipment_used TEXT;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN commute_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN error_log_ref VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;