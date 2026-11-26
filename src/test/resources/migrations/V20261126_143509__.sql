DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN,
    due_date DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, job_title) VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2022-01-15', 95000, 'Lead Dev');
INSERT INTO employee_details (emp_id, full_name, email, dept_id, hire_date, salary, job_title) VALUES (102, 'Bob Jones', 'bob@company.com', 2, '2022-03-22', 80000, 'Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, department_id) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 'Active', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status, department_id) VALUES (2, 'Beta', '2023-02-01', '2023-06-01', 2, 'Planning', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, due_date) VALUES (1, 1, 'Database Schema', 40, 35, TRUE, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, due_date) VALUES (2, 1, 'API Setup', 80, 0, FALSE, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, due_date) VALUES (3, 2, 'Wireframes', 20, 10, TRUE, '2023-02-20');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours, actual_hours, is_completed, due_date) VALUES (4, 2, 'User Testing', 30, 0, FALSE, '2023-05-15');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_description) VALUES (1, 1, 101, 'Technical Lead');
INSERT INTO project_members (assignment_id, project_id, emp_id, role_description) VALUES (2, 2, 102, 'UI Lead');

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN home_address TEXT;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN conference_room_prefix VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN vendor_contact_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN termination_reason TEXT;
ALTER TABLE employee_details ADD COLUMN exit_interview_date DATE;
ALTER TABLE employee_details ADD COLUMN is_eligible_for_rehire BOOLEAN;
ALTER TABLE employee_details ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employee_details ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN secondary_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN educational_degree VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN graduation_year INTEGER;
ALTER TABLE employee_details ADD COLUMN certifications TEXT;
ALTER TABLE employee_details ADD COLUMN skills_list TEXT;
ALTER TABLE employee_details ADD COLUMN hobbies TEXT;
ALTER TABLE employee_details ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN t_shirt_size VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE employee_details ADD COLUMN preferred_laptop_os VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN office_cube_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN tax_rate NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN invoice_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN client_feedback TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN external_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN meeting_id_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN zoom_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN pull_request_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN merge_commit_hash VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_week INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE project_tasks ADD COLUMN reason_for_delay TEXT;
ALTER TABLE project_tasks ADD COLUMN is_on_critical_path BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resource_dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN is_rework_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN customer_satisfaction_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN approved_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP;