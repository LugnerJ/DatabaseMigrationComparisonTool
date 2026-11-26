DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user_read;
DROP USER IF EXISTS application_user_write;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    office_location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    completion_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assignment_start DATE,
    assignment_end DATE
);

CREATE USER application_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO application_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user_write;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO company_departments (department_name, manager_id, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Database Migration', '2023-01-01', 1, 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date, completion_percentage) VALUES (1, 'Initial Design', '2023-03-01', 100);
INSERT INTO project_tasks (milestone_id, task_description, assigned_to, status, estimated_hours) VALUES (1, 'Schema design', 1, 'Completed', 40.00);
INSERT INTO task_comments (task_id, comment_text, commenter_id) VALUES (1, 'Design approved', 2);
INSERT INTO project_assignments (employee_id, project_id, role_description, assignment_start) VALUES (1, 1, 'Lead Dev', '2023-01-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_milestones ADD COLUMN internal_notes TEXT;
ALTER TABLE company_departments ADD COLUMN head_office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE company_departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN priority VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archieved_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN tag_list TEXT;
ALTER TABLE project_milestones ADD COLUMN status VARCHAR(30);
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE employees ADD COLUMN direct_report_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN supervisor_approval_date DATE;
ALTER TABLE company_departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER;
ALTER TABLE company_departments ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(100);
ALTER TABLE projects ADD COLUMN board_type VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN site_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hourly_cost NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(30);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_milestones ADD COLUMN goal_description TEXT;
ALTER TABLE project_tasks ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_days INTEGER;
ALTER TABLE company_departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN flagged_by_user_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN engagement_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN legal_entity_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN total_worked_hours NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN annual_review_month INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_viewable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN custom_meta_data TEXT;
ALTER TABLE task_comments ADD COLUMN system_origin VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN final_evaluation_score NUMERIC(5, 2);
ALTER TABLE company_departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_milestones ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN contact_phone VARCHAR(20)