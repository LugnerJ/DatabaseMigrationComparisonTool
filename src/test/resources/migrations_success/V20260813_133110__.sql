DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('HR', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('John', 'Doe', 'john@company.com', 1, 85000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Jane', 'Smith', 'jane@company.com', 1, 95000, '2019-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 2, 60000, '2021-06-10');

INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 2, 'Active');
INSERT INTO projects (title, start_date, end_date, manager_id, status) VALUES ('Web Redesign', '2023-05-01', '2024-05-01', 1, 'Planning');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Setup AWS environment', 1, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (1, 'Migrate databases', 2, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to, deadline) VALUES (2, 'Design mockups', 1, 1, '2023-06-01 17:00:00');

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN primary_function TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN skill_level INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_hours INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE departments ADD COLUMN project_limit INTEGER;
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN bug_tracking_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN career_path VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_color VARCHAR(10);
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_manager VARCHAR(255);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN effort_actual_hours INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE departments ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN hardware_required BOOLEAN DEFAULT FALSE;