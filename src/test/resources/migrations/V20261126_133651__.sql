DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_description TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    budget_allocated INTEGER,
    project_lead_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT,
    progress_percentage INTEGER,
    reviewer_id INTEGER REFERENCES employees(employee_id),
    task_type VARCHAR(100),
    severity_level VARCHAR(50),
    is_blocked BOOLEAN DEFAULT FALSE
);
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_phone_ext INTEGER;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
INSERT INTO departments (department_id, name, budget, manager_name) VALUES (1, 'Engineering', 5000000.00, 'Alice Smith');
INSERT INTO departments (department_id, name, budget, manager_name) VALUES (2, 'Marketing', 2000000.00, 'Bob Jones');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', 95000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 105000);
INSERT INTO projects (project_id, name, status, department_id) VALUES (101, 'Migration Alpha', 'In Progress', 1);
INSERT INTO projects (project_id, name, status, department_id) VALUES (102, 'Beta Launch', 'Planning', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1001, 101, 'Database Cleanup', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1002, 101, 'Schema Update', 2);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1003, 102, 'Brand Guidelines', 3);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1004, 102, 'Campaign Strategy', 1);
INSERT INTO project_tasks (task_id, project_id, title, priority) VALUES (1005, 102, 'Social Media Setup', 2);
ALTER TABLE employees ADD COLUMN remote_work_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN default_work_week_hours INTEGER;
ALTER TABLE departments ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_website VARCHAR(255);
ALTER TABLE employees ADD COLUMN languages_spoken TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN start_time_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN commute_distance_miles INTEGER;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN marketing_budget_pct INTEGER;
ALTER TABLE projects ADD COLUMN target_launch_quarter VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_stakeholder VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_stakeholder VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN devops_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN security_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN data_privacy_compliance_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE departments ADD COLUMN department_color_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_profitable BOOLEAN;
ALTER TABLE departments ADD COLUMN annual_performance_goal TEXT;
ALTER TABLE departments ADD COLUMN primary_competitor VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_room_number VARCHAR(10);