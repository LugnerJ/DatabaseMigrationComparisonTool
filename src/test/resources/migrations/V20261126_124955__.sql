DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cost_center INTEGER,
    office_location VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER,
    status VARCHAR(50),
    total_budget NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    priority VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    created_by VARCHAR(100),
    updated_by VARCHAR(100),
    archived BOOLEAN DEFAULT FALSE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

GRANT SELECT ON TABLE departments TO report_user;
GRANT SELECT ON TABLE employees TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE project_members TO report_user;
GRANT SELECT ON TABLE project_tasks TO report_user;

INSERT INTO departments (name, cost_center, office_location, budget) VALUES ('Engineering', 101, 'Building A', 500000.00);
INSERT INTO departments (name, cost_center, office_location, budget) VALUES ('Human Resources', 102, 'Building B', 150000.00);
INSERT INTO departments (name, cost_center, office_location, budget) VALUES ('Marketing', 103, 'Building A', 250000.00);
INSERT INTO departments (name, cost_center, office_location, budget) VALUES ('Sales', 104, 'Building C', 300000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 65000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 75000, 'Marketing Manager');

INSERT INTO projects (title, department_id, priority_level, status, total_budget) VALUES ('Alpha Phase', 1, 1, 'In Progress', 100000.00);
INSERT INTO projects (title, department_id, priority_level, status, total_budget) VALUES ('Beta Rollout', 3, 2, 'Planning', 50000.00);

INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Manager', 40);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (1, 2, 'Developer', 40);
INSERT INTO project_members (project_id, employee_id, role, hours_allocated) VALUES (2, 4, 'Coordinator', 20);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, priority, estimated_hours) VALUES (1, 'Design DB', 'Create database schema', 1, 'High', 20);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, priority, estimated_hours) VALUES (1, 'API Setup', 'Configure REST endpoints', 2, 'Medium', 30);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, priority, estimated_hours) VALUES (2, 'Campaign Planning', 'Market analysis', 4, 'High', 15);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, priority, estimated_hours) VALUES (2, 'Social Media Post', 'Draft content', 4, 'Low', 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE employees ADD COLUMN current_bonus_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN sick_days_accrued INTEGER;
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN special_accommodations TEXT;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN vision_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN professional_license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN office_access_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN assigned_hardware_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN software_access_profile VARCHAR(100);
ALTER TABLE employees ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN ip_whitelist_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vpn_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN bio_data_collected BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN public_key_fingerprint VARCHAR(255);
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;