DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT developer_role TO junior_user;
INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Design', 'DSN', 'Building B', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 5);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary_grade) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 4);
INSERT INTO projects (name, description, start_date, manager_id) VALUES ('Database Migration', 'Migrate legacy system', '2023-10-01', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Setup Schemas', 'Create base tables', 1, '2023-10-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Migration Scripts', 'Write transformation logic', 2, '2023-10-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 1, 'Review PR', 'Code review of schema', 1, '2023-10-22 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, title, description, priority, due_date) VALUES (1, 2, 'Deployment', 'Deploy to prod', 3, '2023-11-01 09:00:00');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Project Manager');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Lead Developer');
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN phase_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN work_from_home BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT[];
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN;
ALTER TABLE departments ADD COLUMN support_email_alias VARCHAR(255);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN roadmap_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN logo_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN linkedin_profile_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_id INTEGER;
ALTER TABLE employees ADD COLUMN time_clock_pin INTEGER;
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE departments ADD COLUMN management_level_required INTEGER;
ALTER TABLE employees ADD COLUMN career_path_id INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_deadline TIMESTAMP;
ALTER TABLE departments ADD COLUMN fleet_management_access BOOLEAN;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN financial_model_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_json_text TEXT;
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN executive_sponsor_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN network_zone_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_scope_definition TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE projects ADD COLUMN primary_tech_stack VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN time_logged_total NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN printer_access_rights BOOLEAN;
ALTER TABLE employees ADD COLUMN social_security_last_four VARCHAR(4);
ALTER TABLE projects ADD COLUMN project_type_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(50)