DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    floor_count INTEGER DEFAULT 1,
    postal_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    is_completed BOOLEAN DEFAULT FALSE,
    deadline DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT ON projects TO app_user;
GRANT SELECT ON departments TO app_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT manager_role TO app_user;

INSERT INTO office_locations (city, country, floor_count, postal_code) VALUES ('New York', 'USA', 50, '10001');
INSERT INTO office_locations (city, country, floor_count, postal_code) VALUES ('Berlin', 'Germany', 10, '10115');
INSERT INTO office_locations (city, country, floor_count, postal_code) VALUES ('Tokyo', 'Japan', 30, '100-0001');
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Engineering', 1, 5000000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Marketing', 2, 2000000.00);
INSERT INTO departments (dept_name, location_id, budget) VALUES ('Sales', 3, 3500000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 75000, 'Manager');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, 65000, 'Analyst');
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, priority_level, department_id) VALUES ('Q3 Marketing Push', '2023-07-01', 2, 2);
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (2, 2, 'Campaign Lead');
INSERT INTO project_tasks (project_id, task_title, deadline) VALUES (1, 'Setup Cluster', '2023-05-01');
INSERT INTO project_tasks (project_id, task_title, deadline) VALUES (1, 'Migrate DB', '2023-06-01');
INSERT INTO project_tasks (project_id, task_title, deadline) VALUES (2, 'Design Banners', '2023-08-01');
INSERT INTO project_tasks (project_id, task_title, deadline) VALUES (2, 'Email Blast', '2023-09-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10) DEFAULT 'medium';
ALTER TABLE office_locations ADD COLUMN latitude NUMERIC(9, 6);
ALTER TABLE office_locations ADD COLUMN longitude NUMERIC(9, 6);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE office_locations ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE office_locations ADD COLUMN last_renovation DATE;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE office_locations ADD COLUMN wifi_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE office_locations ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;
ALTER TABLE employees ADD COLUMN performance_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skill_tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE office_locations ADD COLUMN smoking_area_available BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE office_locations ADD COLUMN parking_spaces INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER;
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE departments ADD COLUMN location_type VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN cafeteria_available BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE projects ADD COLUMN legal_terms_accepted BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN hr_contact VARCHAR(50);
ALTER TABLE office_locations ADD COLUMN elevator_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE office_locations ADD COLUMN meeting_rooms_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE departments ADD COLUMN gl_account_number VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_date DATE;
ALTER TABLE office_locations ADD COLUMN printer_model VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN desk_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN external_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(20);
ALTER TABLE office_locations ADD COLUMN ventilation_system_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN escalation_level VARCHAR(10);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN mailing_address_override VARCHAR(255);
ALTER TABLE office_locations ADD COLUMN fire_safety_check_date DATE;
ALTER TABLE project_tasks ADD COLUMN auto_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN quality_standard_id INTEGER;
ALTER TABLE departments ADD COLUMN accounting_year INTEGER;
ALTER TABLE office_locations ADD COLUMN server_room_temp_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);