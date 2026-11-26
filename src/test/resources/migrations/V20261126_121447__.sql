DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_since DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1);
INSERT INTO projects (project_name, start_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority, deadline, assigned_to) VALUES (1, 'Setup Database Cluster', 1, '2023-12-31 23:59:59', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started.', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Lead Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN salary_level INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN location_restriction VARCHAR(255);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3,2) DEFAULT 1.00;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN remote_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN probation_end_date DATE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN substitution_allowed BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE task_comments ADD COLUMN original_message_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_vision TEXT;
ALTER TABLE task_comments ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN resource_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN objective_key_results TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN approval_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN effective_start_date DATE;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE task_comments ADD COLUMN word_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN compliance_clearance_date DATE