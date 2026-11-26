DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    complexity_score INTEGER DEFAULT 0,
    is_billable BOOLEAN DEFAULT TRUE
);

INSERT INTO employees (employee_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice.smith@company.com', 'Manager');
INSERT INTO employees (employee_id, first_name, last_name, email, job_title) VALUES (2, 'Bob', 'Jones', 'bob.jones@company.com', 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie.brown@company.com', 'Analyst');

INSERT INTO departments (dept_id, dept_name, manager_id, budget) VALUES (10, 'Engineering', 1, 500000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, budget) VALUES (20, 'Marketing', 1, 200000.00);

INSERT INTO projects (project_id, project_name, dept_id, budget_allocated) VALUES (101, 'Cloud Migration', 10, 150000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_allocated) VALUES (102, 'Data Warehouse', 10, 250000.00);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, complexity_score) VALUES (1001, 101, 'Setup Instances', 2, 5);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, complexity_score) VALUES (1002, 101, 'Data Backup', 3, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, complexity_score) VALUES (1003, 102, 'Schema Design', 2, 8);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN base_hours INTEGER;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN;
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE employees ADD COLUMN ethnicity VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN building_access_badge_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN wifi_mac_address VARCHAR(20);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN has_parking_pass BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN meal_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE employees ADD COLUMN security_pin_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN bio_data_consent BOOLEAN;
ALTER TABLE employees ADD COLUMN internal_wiki_page VARCHAR(255);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN jira_username VARCHAR(100);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;