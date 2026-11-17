DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (1, 'Engineering', 'ENG', 'Berlin', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (2, 'Human Resources', 'HR', 'Munich', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (3, 'Marketing', 'MKT', 'Hamburg', 200000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (4, 'Sales', 'SAL', 'Berlin', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, budget) VALUES (5, 'Operations', 'OPS', 'Frankfurt', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Schmidt', 'alice@company.com', 85000, 1, '2020-01-15', 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Mueller', 'bob@company.com', 75000, 1, '2021-03-22', 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (103, 'Charlie', 'Weber', 'charlie@company.com', 65000, 3, '2022-06-10', 'Designer');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (104, 'Diana', 'Wagner', 'diana@company.com', 95000, 2, '2019-11-05', 'HR Manager');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id, hire_date, job_title) VALUES (105, 'Eve', 'Becker', 'eve@company.com', 70000, 4, '2023-01-20', 'Sales Rep');

INSERT INTO projects (proj_id, project_name, start_date, end_date, status, owner_id, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress', 101, 1);
INSERT INTO projects (proj_id, project_name, start_date, end_date, status, owner_id, priority_level) VALUES (502, 'Mobile App', '2024-02-01', '2024-08-01', 'Planning', 101, 2);
INSERT INTO projects (proj_id, project_name, start_date, end_date, status, owner_id, priority_level) VALUES (503, 'Campaign Alpha', '2024-03-01', '2024-05-01', 'Completed', 103, 3);

INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, due_date, estimated_hours, actual_hours, complexity_score) VALUES (1001, 501, 102, 'Setup AWS environment', FALSE, '2024-02-15 17:00:00', 40, 35, 5);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, due_date, estimated_hours, actual_hours, complexity_score) VALUES (1002, 501, 101, 'Define database schema', TRUE, '2024-01-30 17:00:00', 20, 22, 3);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, due_date, estimated_hours, actual_hours, complexity_score) VALUES (1003, 502, 102, 'Wireframe design', FALSE, '2024-04-01 17:00:00', 60, 0, 8);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, due_date, estimated_hours, actual_hours, complexity_score) VALUES (1004, 503, 103, 'Create visuals', TRUE, '2024-03-15 17:00:00', 30, 30, 4);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, is_completed, due_date, estimated_hours, actual_hours, complexity_score) VALUES (1005, 501, 102, 'Data validation', FALSE, '2024-05-20 17:00:00', 50, 0, 7);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description_text TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN degree_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN hobby VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE employees ADD COLUMN certifications_list TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active_dept BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN local_language_proficiency VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN cafeteria_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN corporate_credit_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_level_access INTEGER;
ALTER TABLE employees ADD COLUMN personal_web_url TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_donor_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN volunteer_hours_ytd INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_audit_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN travel_preference_seat VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_lunch_time TIME;
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_variance_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN reception_phone_ext VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN board_column_index INTEGER;
ALTER TABLE departments ADD COLUMN visitor_parking_slots INTEGER;
ALTER TABLE employees ADD COLUMN company_car_registration VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_service_schedule VARCHAR(100);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN eyeglass_prescription_data TEXT;
ALTER TABLE projects ADD COLUMN roadmap_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN biometric_id_hash TEXT;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_frequency_goal VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers_summary TEXT;
ALTER TABLE departments ADD COLUMN layout_design_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50)