DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    description TEXT,
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON project_members TO project_manager;
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Sales', 300000.00);
INSERT INTO users (username, email, department_id, role) VALUES ('admin_user', 'admin@corp.com', 1, 'admin'), ('dev_lead', 'dev@corp.com', 1, 'lead'), ('mkt_rep', 'mkt@corp.com', 2, 'member');
INSERT INTO projects (title, owner_id, status, start_date, description, priority) VALUES ('System Migration', 2, 'Active', '2023-01-01', 'Migrating core services', 1), ('Q1 Marketing Campaign', 3, 'Planning', '2023-02-01', 'New social media push', 2);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to) VALUES (1, 'Database Schema update', '2023-03-01', 2), (1, 'API Documentation', '2023-03-15', 2), (2, 'Design Assets', '2023-04-01', 3);
INSERT INTO project_members (project_id, user_id) VALUES (1, 2), (2, 3);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(100)[];
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE users ADD COLUMN birthday DATE;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE users ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(20);
ALTER TABLE project_members ADD COLUMN reports_to INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_office_address TEXT;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE users ADD COLUMN work_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN total_headcount INTEGER;
ALTER TABLE projects ADD COLUMN codebase_repo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE users ADD COLUMN access_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN devops_channel VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN wiki_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE users ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(id);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN printer_ip_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN vacation_days_remaining INTEGER;
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN qbr_date DATE;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN internal_extension VARCHAR(5);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE users ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN date_of_hire DATE;
ALTER TABLE departments ADD COLUMN project_approval_required BOOLEAN;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN performance_monitor_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN entry_date DATE;
ALTER TABLE users ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN energy_rating INTEGER;
ALTER TABLE projects ADD COLUMN sla_agreement_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_completion_date DATE;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20)