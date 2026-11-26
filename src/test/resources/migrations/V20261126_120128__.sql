DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    contact_email VARCHAR(255),
    internal_code INT
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    bio TEXT,
    date_of_birth DATE,
    org_id INT,
    FOREIGN KEY (org_id) REFERENCES organizations(org_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INT,
    created_by VARCHAR(100),
    FOREIGN KEY (org_id) REFERENCES organizations(org_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    user_id INT,
    role_name VARCHAR(100),
    joined_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES user_profiles(profile_id)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    title VARCHAR(255),
    description TEXT,
    assigned_to INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN,
    complexity_level INT,
    task_type VARCHAR(50),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES user_profiles(profile_id)
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP,
    old_value TEXT,
    new_value TEXT,
    ip_address VARCHAR(45)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON organizations TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user;

INSERT INTO organizations VALUES (1, 'Alpha Corp', CURRENT_TIMESTAMP, TRUE, 'North', 'admin@alpha.com', 101);
INSERT INTO organizations VALUES (2, 'Beta Ltd', CURRENT_TIMESTAMP, TRUE, 'South', 'support@beta.com', 102);
INSERT INTO organizations VALUES (3, 'Gamma Inc', CURRENT_TIMESTAMP, TRUE, 'West', 'contact@gamma.com', 103);
INSERT INTO organizations VALUES (4, 'Delta LLC', CURRENT_TIMESTAMP, TRUE, 'East', 'info@delta.com', 104);
INSERT INTO organizations VALUES (5, 'Epsilon Co', CURRENT_TIMESTAMP, TRUE, 'North', 'ops@epsilon.com', 105);

INSERT INTO user_profiles VALUES (1, 'alice', 'Alice Smith', 'Lead dev', '1990-01-01', 1);
INSERT INTO user_profiles VALUES (2, 'bob', 'Bob Jones', 'Project Manager', '1985-05-15', 1);
INSERT INTO user_profiles VALUES (3, 'charlie', 'Charlie Brown', 'Analyst', '1992-03-20', 2);
INSERT INTO user_profiles VALUES (4, 'david', 'David Miller', 'Designer', '1995-07-10', 3);
INSERT INTO user_profiles VALUES (5, 'eve', 'Eve Davis', 'QA Engineer', '1993-11-22', 4);

INSERT INTO projects VALUES (1, 1, 'Cloud Migration', 'Migrate to AWS', '2023-01-01', '2023-12-31', 50000.00, 'In Progress', 1, 'admin');
INSERT INTO projects VALUES (2, 2, 'Mobile App', 'Develop iOS app', '2023-02-01', '2023-11-01', 75000.00, 'Planning', 2, 'manager');
INSERT INTO projects VALUES (3, 3, 'Data Warehouse', 'Setup Redshift', '2023-03-01', '2023-10-01', 100000.00, 'Active', 1, 'admin');

INSERT INTO project_tasks VALUES (1, 1, 'Setup VPC', 'Network config', 1, '2023-02-01 10:00:00', FALSE, 5, 'Infra');
INSERT INTO project_tasks VALUES (2, 1, 'EC2 Config', 'Instance sizing', 1, '2023-03-01 10:00:00', FALSE, 3, 'Infra');
INSERT INTO project_tasks VALUES (3, 2, 'UI Design', 'Wireframes', 4, '2023-04-01 10:00:00', TRUE, 4, 'Design');
INSERT INTO project_tasks VALUES (4, 3, 'Schema Design', 'DDL Scripts', 3, '2023-05-01 10:00:00', FALSE, 5, 'Backend');
INSERT INTO project_tasks VALUES (5, 3, 'ETL Pipeline', 'Python jobs', 3, '2023-06-01 10:00:00', FALSE, 4, 'Backend');

ALTER TABLE organizations ADD COLUMN legacy_id INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN location_coords VARCHAR(50);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN reports_to INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN access_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_score INT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE organizations ADD COLUMN head_office_address TEXT;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN bug_severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE audit_logs ADD COLUMN client_version VARCHAR(50);
ALTER TABLE organizations ADD COLUMN founder_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE audit_logs ADD COLUMN request_uri TEXT;
ALTER TABLE organizations ADD COLUMN established_date DATE;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN business_value_score INT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT;
ALTER TABLE organizations ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN slack_handle VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN kanban_column VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE project_tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN parent_org_id INT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN certification_list TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE organizations ADD COLUMN revenue_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INT;
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_synced_at TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN documentation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN release_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN incident_ref_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN app_module VARCHAR(50)