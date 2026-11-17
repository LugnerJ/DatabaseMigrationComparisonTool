DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    summary TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building A', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building D', 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', '2019-03-22', 1, 92000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2021-06-10', 2, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Diana', 'Evans', 'diana@company.com', '2018-11-05', 3, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Edward', 'Frank', 'edward@company.com', '2022-02-28', 4, 95000);

INSERT INTO projects (title, description, status, priority) VALUES ('Migration Alpha', 'Database cloud migration', 'in_progress', 1);
INSERT INTO projects (title, description, status, priority) VALUES ('Marketing Campaign', 'Social media outreach', 'planning', 2);
INSERT INTO projects (title, description, status, priority) VALUES ('Internal Portal', 'Employee HR system', 'in_progress', 1);

INSERT INTO tasks (project_id, assigned_to, summary, estimated_hours) VALUES (1, 1, 'Data cleanup', 40);
INSERT INTO tasks (project_id, assigned_to, summary, estimated_hours) VALUES (1, 2, 'Schema verification', 20);
INSERT INTO tasks (project_id, assigned_to, summary, estimated_hours) VALUES (3, 4, 'User feedback synthesis', 30);

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Initial cleanup started', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Progressing as expected', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (3, 'Needs more depth', 4);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'System Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Product Owner');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN department_owner INTEGER REFERENCES departments(department_id);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reference_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN compensation_adjust NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN resolution_time TIMESTAMP;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN climate_control BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linked_in_profile TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN hidden_from_client BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN vehicle_plate VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags_array TEXT;
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN action_required BOOLEAN;
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN vendor_id INTEGER;
ALTER TABLE tasks ADD COLUMN external_link TEXT;
ALTER TABLE departments ADD COLUMN parking_spots_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN emoji_reaction VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_pref_confirmed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN linked_task_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_assignments ADD COLUMN time_off_taken INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN follow_up_date DATE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN emergency_evac_point VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_manager_override BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN escalation_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN disability_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN feedback_submitted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(5);
ALTER TABLE tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN issue_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_taxable BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN travel_requirement_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_notify_list TEXT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_requirements TEXT;
ALTER TABLE departments ADD COLUMN is_open_plan BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN task_authorization_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN source_ip_address VARCHAR(45)