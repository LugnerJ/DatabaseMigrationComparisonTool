DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS dev_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated INTEGER,
    department_ref INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE,
    hours_assigned INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id)
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 300000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000, 'Junior Dev');
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (501, 'Cloud Migration', 'Active', 100000);
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 501, 101, 'Lead Architect');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (1001, 501, 'Setup environment', 101, 20);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, estimated_hours) VALUES (1002, 501, 'Data migration', 102, 40);
GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT ON project_members TO dev_user;
GRANT SELECT ON project_tasks TO dev_user;
GRANT INSERT ON project_tasks TO dev_user;
GRANT UPDATE ON project_tasks TO dev_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE employees ADD COLUMN hobby_interest VARCHAR(100);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN pant_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size INTEGER;
ALTER TABLE employees ADD COLUMN emergency_notes TEXT;
ALTER TABLE employees ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_wiki_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_ratio NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN passport_expiry DATE;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN building_access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN monitor_count INTEGER;
ALTER TABLE employees ADD COLUMN keyboard_layout VARCHAR(20);
ALTER TABLE employees ADD COLUMN ergonomic_chair_requested BOOLEAN;
ALTER TABLE employees ADD COLUMN work_from_home_allowance_usd INTEGER;
ALTER TABLE employees ADD COLUMN quarterly_bonus_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN stock_options_granted INTEGER;
ALTER TABLE employees ADD COLUMN vesting_start_date DATE;
ALTER TABLE employees ADD COLUMN reporting_line_lead VARCHAR(50);
ALTER TABLE employees ADD COLUMN team_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN legacy_employee_id VARCHAR(20)