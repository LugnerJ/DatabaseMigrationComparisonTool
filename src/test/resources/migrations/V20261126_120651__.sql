DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_level INTEGER DEFAULT 1,
    active_status BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employee_records(employee_id),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_records(employee_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_records(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employee_records TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO employee_records (first_name, last_name, email_address) VALUES ('John', 'Doe', 'john.doe@company.com');
INSERT INTO employee_records (first_name, last_name, email_address) VALUES ('Jane', 'Smith', 'jane.smith@company.com');
INSERT INTO company_departments (dept_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, dept_id, priority_level) VALUES ('Cloud Migration', 1, 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Setup environment', 2, 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Define architecture', 1, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Initial migration', 2, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Testing', 1, 30);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Production release', 1, 10);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Data cleanup', 2, 50);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Documentation', 2, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'User training', 1, 15);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Code review', 1, 25);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Bug fixing', 2, 60);

ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN location_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER REFERENCES employee_records(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN label_tag VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN birth_date DATE;
ALTER TABLE employee_records ADD COLUMN home_address TEXT;
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN department_id INTEGER REFERENCES company_departments(dept_id);
ALTER TABLE projects ADD COLUMN description_text TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES employee_records(employee_id);
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_log TEXT;
ALTER TABLE company_departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN financial_fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(30);
ALTER TABLE projects ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_members ADD COLUMN end_date DATE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES employee_records(employee_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employee_records ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN tax_identification_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_records ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN office_room_number VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN skill_set TEXT;
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE employee_records ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN employment_type VARCHAR(30);
ALTER TABLE employee_records ADD COLUMN probation_end_date DATE;
ALTER TABLE employee_records ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN office_location_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN office_location_country VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN timezone_offset INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_site_url TEXT;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);