DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE,
    middle_name VARCHAR(100),
    social_security_number VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50),
    home_address TEXT
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employee_departments (
    link_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    description TEXT,
    budget_allocated NUMERIC(20, 2),
    is_internal BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline DATE,
    completion_percentage INTEGER DEFAULT 0,
    task_notes TEXT,
    created_by_user VARCHAR(100),
    last_updated_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON departments TO project_manager;

GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 'NYC-01', 5000000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 'LAX-02', 2000000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Operations', 'CHI-03', 3500000.00);

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 75000.00);

INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Q3 Branding', '2023-04-01', 2, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completion_percentage) VALUES (1, 'Setup DB Cluster', 1, '2023-05-01', 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completion_percentage) VALUES (1, 'Configure Networking', 2, '2023-06-01', 50);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, completion_percentage) VALUES (2, 'Design Logo', 3, '2023-07-01', 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_permit_expiry DATE;
ALTER TABLE employees ADD COLUMN team_lead_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN vehicle_license_plate VARCHAR(20);
ALTER TABLE employees ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_agreement_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN employee_handbook_signed BOOLEAN;
ALTER TABLE employees ADD COLUMN hardware_assigned_serial VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_access_levels TEXT;
ALTER TABLE employees ADD COLUMN company_car_issued BOOLEAN;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN benefit_plan_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN next_of_kin_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE employees ADD COLUMN active_directory_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN sso_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN has_disability_accommodations BOOLEAN;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN hat_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_lunch_spot VARCHAR(100);