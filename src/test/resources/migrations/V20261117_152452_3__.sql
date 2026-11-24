DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    department_code CHAR(5) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(100),
    office_floor INTEGER,
    contact_email VARCHAR(255)
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary INTEGER,
    phone_number VARCHAR(20),
    is_remote BOOLEAN,
    employment_status VARCHAR(50),
    years_experience INTEGER,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    completion_percentage INTEGER,
    phase VARCHAR(50),
    project_lead_id INTEGER REFERENCES employee_profiles(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    is_billable BOOLEAN,
    task_notes TEXT,
    created_by VARCHAR(100)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employee_profiles(id),
    comment_body TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN,
    revision_number INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    assignment_date DATE,
    role_description VARCHAR(255),
    is_lead BOOLEAN,
    allocation_percentage INTEGER
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_lead;
GRANT SELECT, INSERT ON task_comments TO project_lead;
GRANT SELECT, INSERT ON project_assignments TO project_lead;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN sprint_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers_identified BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
INSERT INTO departments (name, location, department_code) VALUES ('Engineering', 'Building A', 'ENG01');
INSERT INTO departments (name, location, department_code) VALUES ('Sales', 'Building B', 'SLS01');
INSERT INTO departments (name, location, department_code) VALUES ('Marketing', 'Building C', 'MKT01');
INSERT INTO employee_profiles (first_name, last_name, job_title) VALUES ('John', 'Doe', 'Engineer');
INSERT INTO employee_profiles (first_name, last_name, job_title) VALUES ('Jane', 'Smith', 'Manager');
INSERT INTO projects (title, client_name, priority_level) VALUES ('Alpha Deployment', 'Client X', 1);
INSERT INTO projects (title, client_name, priority_level) VALUES ('Beta Refactoring', 'Client Y', 2);
INSERT INTO project_tasks (task_name, status, estimated_hours) VALUES ('Fix Bugs', 'Open', 10);
INSERT INTO project_tasks (task_name, status, estimated_hours) VALUES ('Write Docs', 'Done', 5);
INSERT INTO task_comments (comment_body, revision_number) VALUES ('Initial review', 1);
INSERT INTO task_comments (comment_body, revision_number) VALUES ('Second review', 2);
INSERT INTO project_assignments (role_description, is_lead) VALUES ('Lead Dev', TRUE);
INSERT INTO project_assignments (role_description, is_lead) VALUES ('Support', FALSE);
UPDATE departments SET budget = 50000.00 WHERE department_code = 'ENG01';
UPDATE departments SET budget = 30000.00 WHERE department_code = 'SLS01';
UPDATE employee_profiles SET salary = 90000 WHERE job_title = 'Engineer';
UPDATE employee_profiles SET salary = 120000 WHERE job_title = 'Manager';
UPDATE projects SET completion_percentage = 50 WHERE priority_level = 1;
UPDATE projects SET completion_percentage = 10 WHERE priority_level = 2;
UPDATE project_tasks SET actual_hours = 8 WHERE status = 'Done';
UPDATE task_comments SET sentiment_score = 0.95 WHERE revision_number = 1;
UPDATE project_assignments SET allocation_percentage = 100 WHERE is_lead = TRUE;
UPDATE project_assignments SET allocation_percentage = 50 WHERE is_lead = FALSE;
REVOKE ALL PRIVILEGES ON TABLE task_comments FROM hr_manager;
REVOKE ALL PRIVILEGES ON TABLE project_assignments FROM hr_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO hr_manager;
GRANT USAGE ON SCHEMA public TO project_lead;
ALTER TABLE departments ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_of_contract_date DATE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE departments ADD COLUMN site_manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN workspace_assigned VARCHAR(50);
ALTER TABLE departments ADD COLUMN country_iso VARCHAR(2);
ALTER TABLE employee_profiles ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN laptop_serial VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN user_role_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN delivery_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN flagging_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_role_type_id INTEGER;
ALTER TABLE departments ADD COLUMN vat_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN disability_status BOOLEAN;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimation_method_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address_recorded VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN training_completed BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_jurisdiction VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN blood_type VARCHAR(3);
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE task_comments ADD COLUMN browser_fingerprint VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_check_date DATE;