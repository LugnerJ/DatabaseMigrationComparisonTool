DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_metadata (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255),
    fiscal_year_start DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget DECIMAL(15, 2)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    priority_level INT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    description TEXT,
    assigned_to INT REFERENCES employees(emp_id),
    deadline DATE,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

GRANT SELECT ON organization_metadata TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT SELECT, INSERT ON TABLE task_comments TO analyst_user;

INSERT INTO organization_metadata (org_id, org_name, fiscal_year_start) VALUES (1, 'Global Tech Solutions', '2024-01-01');

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Engineering', 'New York', 5000000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (20, 'Data Science', 'San Francisco', 3500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (30, 'Marketing', 'London', 2000000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 10, '2020-05-15', 95000, 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 20, '2021-02-10', 88000, 'Analyst');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, job_title) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 10, '2022-08-20', 92000, 'Engineer');

INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority_level) VALUES (101, 'Cloud Migration', '2024-03-01', '2024-12-01', 10, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority_level) VALUES (102, 'Data Warehouse', '2024-01-15', '2024-06-30', 20, 2);

INSERT INTO tasks (task_id, project_id, title, description, assigned_to, deadline, status) VALUES (501, 101, 'Setup VPC', 'Configure private networks', 1, '2024-04-01', 'Complete');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, deadline, status) VALUES (502, 102, 'Clean Datasets', 'Remove NULL entries', 2, '2024-03-15', 'In Progress');

INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at) VALUES (1, 501, 1, 'VPC configured successfully', '2024-03-25 10:00:00');
INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at) VALUES (2, 502, 2, 'Still working on outlier detection', '2024-03-10 14:30:00');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (1, 101, 1, 'Lead', '2024-03-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assigned_date) VALUES (2, 101, 3, 'Support', '2024-03-05');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE organization_metadata ADD COLUMN country_code VARCHAR(5);
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN github_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_allocation INT;
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE organization_metadata ADD COLUMN vat_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level INT;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN DEFAULT TRUE;
ALTER TABLE organization_metadata ADD COLUMN registration_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_assignments ADD COLUMN resource_level INT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE departments ADD COLUMN regional_office_id INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE organization_metadata ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_id INT;
ALTER TABLE employees ADD COLUMN parking_spot_id INT;
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE departments ADD COLUMN security_clearance_level INT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE organization_metadata ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_time_minutes INT;
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN cleaning_schedule VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_metadata ADD COLUMN website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN locker_number INT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN last_review_date DATE;
ALTER TABLE project_assignments ADD COLUMN equipment_id INT;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_priority INT;
ALTER TABLE organization_metadata ADD COLUMN tax_filing_cycle VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE employees ADD COLUMN annual_leave_days INT;
ALTER TABLE tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE organization_metadata ADD COLUMN audit_cycle_months INT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN air_conditioning_zone VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE organization_metadata ADD COLUMN iso_certification_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(30);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INT;
ALTER TABLE departments ADD COLUMN reception_desk_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobby_category VARCHAR(50);
ALTER TABLE organization_metadata ADD COLUMN corporate_entity_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN electrical_load_capacity_kw INT;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN source_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE projects ADD COLUMN vendor_contact_id INT;
ALTER TABLE organization_metadata ADD COLUMN headquarters_address TEXT;
ALTER TABLE departments ADD COLUMN parking_permit_quota INT;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vpn_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN file_attachment_id INT;
ALTER TABLE employees ADD COLUMN dietary_preferences VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN primary_service_vendor VARCHAR(100);
ALTER TABLE organization_metadata ADD COLUMN regulatory_body_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN log_entry_count INT;
ALTER TABLE project_assignments ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN read_by_management BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN desk_location_coordinate VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN evacuation_assembly_point VARCHAR(50);
ALTER TABLE organization_metadata ADD COLUMN duns_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage FLOAT;
ALTER TABLE project_assignments ADD COLUMN keycard_id_number VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN thread_root_id INT;
ALTER TABLE employees ADD COLUMN previous_employer_id INT;
ALTER TABLE projects ADD COLUMN approval_signature_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(50)