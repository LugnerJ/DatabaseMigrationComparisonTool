DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS project_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_location VARCHAR(200),
    contact_email VARCHAR(255)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    client_name VARCHAR(200),
    total_estimated_hours INT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    emergency_contact VARCHAR(100)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_in_project VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated INT
);
CREATE TABLE employee_performance (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(id),
    review_date DATE,
    score INT,
    comments TEXT,
    reviewer_name VARCHAR(100)
);
CREATE TABLE department_resources (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    resource_name VARCHAR(100),
    quantity INT,
    purchase_date DATE,
    warranty_expiry DATE
);
CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO hr_manager;
GRANT SELECT ON projects TO hr_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_lead;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_lead;
GRANT SELECT ON employees TO project_lead;
INSERT INTO departments (name, budget, manager_name) VALUES ('Engineering', 500000.00, 'Alice Smith');
INSERT INTO departments (name, budget, manager_name) VALUES ('Sales', 250000.00, 'Bob Jones');
INSERT INTO departments (name, budget, manager_name) VALUES ('Marketing', 150000.00, 'Charlie Brown');
INSERT INTO projects (title, description, priority, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', 1, 'In Progress');
INSERT INTO projects (title, description, priority, status) VALUES ('Mobile App', 'Develop IOS and Android app', 2, 'Planning');
INSERT INTO projects (title, description, priority, status) VALUES ('SEO Audit', 'Improve website visibility', 3, 'Completed');
INSERT INTO employees (first_name, last_name, department_id, salary, job_title) VALUES ('David', 'Wilson', 1, 95000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, department_id, salary, job_title) VALUES ('Eva', 'Green', 1, 85000, 'DevOps Engineer');
INSERT INTO employees (first_name, last_name, department_id, salary, job_title) VALUES ('Frank', 'Castle', 2, 70000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, department_id, salary, job_title) VALUES ('Grace', 'Hopper', 3, 75000, 'Marketing Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated) VALUES (1, 1, 'Architect', 120);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated) VALUES (1, 2, 'DevOps', 100);
INSERT INTO project_assignments (project_id, employee_id, role_in_project, hours_allocated) VALUES (2, 1, 'Lead Dev', 200);
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (1, '2023-12-01', 9, 'Excellent performance');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (2, '2023-12-01', 8, 'Good technical skills');
INSERT INTO employee_performance (employee_id, review_date, score, comments) VALUES (3, '2023-12-01', 7, 'Meeting targets');
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Server Rack', 2);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (1, 'Developer Laptop', 10);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (2, 'CRM Licenses', 20);
INSERT INTO department_resources (department_id, resource_name, quantity) VALUES (3, 'Design Software', 5);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_limit INT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_performance ADD COLUMN reviewer_id INT;
ALTER TABLE department_resources ADD COLUMN assigned_to VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN lead_developer_id INT;
ALTER TABLE project_assignments ADD COLUMN submission_deadline DATE;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE department_resources ADD COLUMN location_room VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT;
ALTER TABLE employee_performance ADD COLUMN next_review_due DATE;
ALTER TABLE department_resources ADD COLUMN maintenance_frequency VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_assignments ADD COLUMN complexity_score INT;
ALTER TABLE employee_performance ADD COLUMN peers_feedback TEXT;
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE employee_performance ADD COLUMN self_assessment TEXT;
ALTER TABLE department_resources ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE employee_performance ADD COLUMN manager_signature VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN is_shared BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN site_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN hourly_rate INT;
ALTER TABLE employee_performance ADD COLUMN goal_alignment_score INT;
ALTER TABLE department_resources ADD COLUMN asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN qa_manager_id INT;
ALTER TABLE project_assignments ADD COLUMN billable_hours INT;
ALTER TABLE employee_performance ADD COLUMN training_recommendation TEXT;
ALTER TABLE department_resources ADD COLUMN replacement_cost NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN facility_id INT;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN performance_category VARCHAR(20);
ALTER TABLE department_resources ADD COLUMN last_serviced_date DATE;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_international BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN client_approval_date DATE;
ALTER TABLE employee_performance ADD COLUMN bonus_amount INT;
ALTER TABLE department_resources ADD COLUMN purchase_order_no VARCHAR(50);
ALTER TABLE employees ADD COLUMN highest_education VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN approval_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN task_description TEXT;
ALTER TABLE employee_performance ADD COLUMN promotion_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN current_value NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN kpi_goal VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN disciplinary_action BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN usage_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN security_level INT;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN wellness_rating INT;
ALTER TABLE department_resources ADD COLUMN custodian_name VARCHAR(100)