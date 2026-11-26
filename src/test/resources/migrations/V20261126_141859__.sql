DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Finance', 'Building C', 300000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (5, 'Operations', 'Building A', 400000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 1, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2019-05-22', 92000.00, 1, 'Team Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (3, 'Alice', 'Johnson', 'alice.j@company.com', '2021-03-10', 70000.00, 2, 'Marketing Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (4, 'Bob', 'Brown', 'bob.b@company.com', '2022-08-01', 65000.00, 3, 'HR Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (5, 'Charlie', 'Davis', 'charlie.d@company.com', '2020-11-12', 78000.00, 4, 'Financial Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 100000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (2, 'Brand Overhaul', '2023-02-01', '2023-06-30', 50000.00, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, manager_id) VALUES (3, 'Internal Audit', '2023-03-01', '2023-09-30', 30000.00, 5);

INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (1, 1, 1, 'Lead Dev', '2023-01-02');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (2, 1, 2, 'Project Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_at) VALUES (3, 2, 3, 'Manager', '2023-02-01');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, status) VALUES (1, 1, 'Server Setup', 1, '2023-02-15', 1, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, status) VALUES (2, 1, 'Data Backup', 2, '2023-03-01', 2, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, status) VALUES (3, 2, 'Logo Redesign', 3, '2023-04-01', 1, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, status) VALUES (4, 3, 'Documentation', 5, '2023-05-01', 3, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, priority, status) VALUES (5, 1, 'Load Testing', 1, '2023-06-01', 2, 'Pending');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE employees ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN ssn VARCHAR(20);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER DEFAULT 3;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN social_security_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_routing_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN military_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN ethnic_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE employees ADD COLUMN cert_1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN cert_2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN cert_3 VARCHAR(255);
ALTER TABLE employees ADD COLUMN hobby_1 VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby_2 VARCHAR(100);
ALTER TABLE employees ADD COLUMN hobby_3 VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_address VARCHAR(500);
ALTER TABLE employees ADD COLUMN reference_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN reference_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN reference_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE employees ADD COLUMN medical_notes TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN workstation_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN cube_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN mac_address VARCHAR(17);
ALTER TABLE employees ADD COLUMN vpn_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE employees ADD COLUMN updated_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN created_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN rehire_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN commission_rate NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN dental_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_amount NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN disability_insurance_coverage VARCHAR(100);
ALTER TABLE employees ADD COLUMN flexible_spending_account BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN health_savings_account_balance NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN sick_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN personal_days_accrued NUMERIC(5, 1);
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_reports_count INTEGER;
ALTER TABLE employees ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN portfolio_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_work_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_line VARCHAR(20);
ALTER TABLE employees ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN pager_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN mobile_device_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN docking_station_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_fulltime BOOLEAN DEFAULT TRUE