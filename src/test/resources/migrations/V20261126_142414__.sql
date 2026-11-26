DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(20, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    priority INT
);

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, TRUE);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, TRUE);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 95000.00, TRUE);

INSERT INTO departments VALUES (101, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments VALUES (102, 'Marketing', 'Building B', 250000.00);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'In Progress');
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-06-01', '2023-09-01', 102, 'Planning');

INSERT INTO project_members VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_members VALUES (2, 1, 3, 'Developer');
INSERT INTO project_members VALUES (3, 2, 2, 'Coordinator');

INSERT INTO project_tasks VALUES (1, 1, 'Configure VPC', 1, '2023-02-01 09:00:00', 1);
INSERT INTO project_tasks VALUES (2, 1, 'Deploy Database', 3, '2023-03-15 17:00:00', 2);
INSERT INTO project_tasks VALUES (3, 2, 'Design Logo', 2, '2023-07-20 12:00:00', 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN computer_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN vpn_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_cluster VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level INT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN vendor_access_allowed BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE departments ADD COLUMN physical_access_card_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN printing_quota INT;
ALTER TABLE departments ADD COLUMN training_budget NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN equipment_count INT;
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN client_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(20);
ALTER TABLE projects ADD COLUMN expected_revenue NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN compliance_cert VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_tier VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan BOOLEAN;
ALTER TABLE projects ADD COLUMN geo_restriction VARCHAR(50);
ALTER TABLE projects ADD COLUMN api_access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;