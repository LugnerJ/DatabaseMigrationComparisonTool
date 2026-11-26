DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_email VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    details TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, manager_email) VALUES ('Engineering', 500000.00, 'boss@corp.com');
INSERT INTO departments (name, budget, manager_email) VALUES ('Sales', 200000.00, 'sales.lead@corp.com');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@corp.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Jones', 'bob@corp.com', 75000, '2021-03-22');
INSERT INTO projects (name, description, start_date, priority) VALUES ('Cloud Migration', 'Moving infra to cloud', '2023-05-01', 1);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup VPC', 'in-progress', 40);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE tasks ADD COLUMN archieved BOOLEAN;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER REFERENCES tasks(id);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN website_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN duration_months INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN automated_test_suite VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN deleted_by_user VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_project_id INTEGER REFERENCES projects(id);
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN last_edited_timestamp TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_date DATE;
ALTER TABLE projects ADD COLUMN quarterly_goal_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN issue_tracking_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN encryption_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN yearly_performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN client_support_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN reporting_line_manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_headquarter_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_gate_id INTEGER;
ALTER TABLE task_comments ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN draft_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_completed_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN direct_report_id INTEGER;
ALTER TABLE departments ADD COLUMN organization_unit_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN acceptance_criteria_text TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_result VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE employees ADD COLUMN home_address_zipcode VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active_department BOOLEAN;
ALTER TABLE projects ADD COLUMN portfolio_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_role_assignment BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE departments ADD COLUMN local_currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN delivery_model VARCHAR(50);
ALTER TABLE tasks ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE task_comments ADD COLUMN editor_user_id INTEGER REFERENCES employees(id);
ALTER TABLE project_assignments ADD COLUMN emergency_contact_info VARCHAR(255);
ALTER TABLE employees ADD COLUMN medical_record_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN corporate_entity_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(255)