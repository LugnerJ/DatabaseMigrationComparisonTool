DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    years_of_service INTEGER,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    assigned_budget NUMERIC(15, 2),
    manager_id INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    deadline TIMESTAMP,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    status VARCHAR(50),
    priority INTEGER,
    complexity_score INTEGER,
    risk_factor NUMERIC(3, 2),
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    efficiency_rating NUMERIC(4, 2),
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (1, 'Engineering', 'NYC-01', 500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget_allocation) VALUES (2, 'Design', 'SF-02', 250000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (501, 'Migration Alpha', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, status, priority_level) VALUES (502, 'Beta Refactor', 'Planned', 2);
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, status) VALUES (1001, 501, 'Setup DB', 10.0, 'In Progress');
INSERT INTO tasks (task_id, project_id, task_name, estimated_hours, status) VALUES (1002, 501, 'Auth Integration', 25.0, 'Pending');
INSERT INTO project_assignments (employee_id, project_id, role_description, assigned_date) VALUES (101, 501, 'Lead Dev', '2023-01-01');
INSERT INTO project_assignments (employee_id, project_id, role_description, assigned_date) VALUES (102, 501, 'Support Dev', '2023-01-02');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN milestone_goal VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_cycle_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN original_plan_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN variance_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN complexity_multiplier NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN language_preference VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN working_hours_start TIME;
ALTER TABLE project_assignments ADD COLUMN working_hours_end TIME;
ALTER TABLE project_assignments ADD COLUMN holiday_preference_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_reference_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_code_hash VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN sync_status VARCHAR(20)