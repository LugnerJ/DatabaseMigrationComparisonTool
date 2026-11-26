DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    base_salary INTEGER
);
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    head_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    department_id INTEGER REFERENCES company_departments(department_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_title VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
INSERT INTO employees (employee_id, full_name, email, base_salary) VALUES (1, 'Alice Smith', 'alice@company.com', 80000);
INSERT INTO employees (employee_id, full_name, email, base_salary) VALUES (2, 'Bob Jones', 'bob@company.com', 60000);
INSERT INTO employees (employee_id, full_name, email, base_salary) VALUES (3, 'Charlie Brown', 'charlie@company.com', 75000);
INSERT INTO company_departments (department_id, department_name, head_employee_id) VALUES (10, 'Engineering', 1);
INSERT INTO company_departments (department_id, department_name, head_employee_id) VALUES (20, 'Marketing', 3);
INSERT INTO projects (project_id, project_name, department_id, budget) VALUES (100, 'Cloud Migration', 10, 500000);
INSERT INTO projects (project_id, project_name, department_id, budget) VALUES (200, 'Brand Launch', 20, 200000);
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level) VALUES (500, 100, 'Database Setup', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level) VALUES (501, 100, 'API Documentation', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority_level) VALUES (600, 200, 'Design Assets', 1);
INSERT INTO task_comments (comment_id, task_id, comment_body) VALUES (9000, 500, 'Initial server config done');
INSERT INTO task_comments (comment_id, task_id, comment_body) VALUES (9001, 501, 'Need more time for OAuth details');
INSERT INTO task_comments (comment_id, task_id, comment_body) VALUES (9002, 600, 'Waiting for branding guidelines');
ALTER TABLE employees ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO junior_developer;
GRANT SELECT, INSERT ON project_tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
ALTER TABLE employees ADD COLUMN office_building_code INTEGER;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN certifications_list VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN internal_website_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE company_departments ADD COLUMN is_international BOOLEAN;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE employees ADD COLUMN badge_number INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE company_departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN skills_summary VARCHAR(1000);
ALTER TABLE company_departments ADD COLUMN maintenance_schedule_notes VARCHAR(1000);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN automated_testing_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE company_departments ADD COLUMN union_representative_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN client_feedback_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_needed BOOLEAN;
ALTER TABLE employees ADD COLUMN disability_status_declared BOOLEAN;
ALTER TABLE company_departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating_last_year INTEGER;
ALTER TABLE company_departments ADD COLUMN operating_costs_monthly INTEGER;
ALTER TABLE projects ADD COLUMN penalty_clauses_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_group_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(30);
ALTER TABLE company_departments ADD COLUMN waste_management_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN security_level_required INTEGER;
ALTER TABLE projects ADD COLUMN insurance_provider_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE company_departments ADD COLUMN facility_maintenance_owner VARCHAR(255);
ALTER TABLE projects ADD COLUMN cross_departmental_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reporting_period_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_withholding_rate DECIMAL;
ALTER TABLE company_departments ADD COLUMN logistics_provider_id INTEGER;
ALTER TABLE projects ADD COLUMN proprietary_data_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE employees ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN facility_capacity INTEGER;
ALTER TABLE projects ADD COLUMN expected_roi_percentage DECIMAL;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE company_departments ADD COLUMN energy_consumption_goal_kwh INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN work_anniversary_date DATE;
ALTER TABLE company_departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN research_and_development_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN blood_type_emergency_record VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN procurement_system_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_minutes INTEGER;
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN disaster_recovery_plan_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN intellectual_property_rights_owner VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN educational_background_summary VARCHAR(1000);
ALTER TABLE company_departments ADD COLUMN public_relations_contact_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN infrastructure_cost_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_pipeline_name VARCHAR(100)