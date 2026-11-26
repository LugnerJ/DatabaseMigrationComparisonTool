DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user_v1;
DROP USER IF EXISTS readonly_analyst;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    tax_identifier VARCHAR(50),
    contact_email VARCHAR(255),
    internal_ref_code VARCHAR(100),
    description TEXT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    floor_number INT,
    office_extension VARCHAR(20),
    cost_center_code VARCHAR(50)
);

CREATE TABLE company_users (
    user_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    username VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE,
    role_level INT,
    account_status VARCHAR(50),
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT REFERENCES company_users(user_id),
    bio TEXT,
    skills_list TEXT,
    linkedin_url VARCHAR(500),
    github_handle VARCHAR(100),
    preferred_language VARCHAR(50),
    notification_preference VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    owner_id INT REFERENCES company_users(user_id),
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority_level INT,
    project_status VARCHAR(50),
    estimated_hours INT,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES company_users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_weight INT,
    difficulty_rating INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES company_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    reply_to_id INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES company_users(user_id),
    role_description VARCHAR(255),
    access_level INT,
    date_joined TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_users TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user_v1;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user_v1;

GRANT SELECT ON organizations TO readonly_analyst;
GRANT SELECT ON departments TO readonly_analyst;
GRANT SELECT ON company_users TO readonly_analyst;
GRANT SELECT ON user_profiles TO readonly_analyst;
GRANT SELECT ON projects TO readonly_analyst;
GRANT SELECT ON project_tasks TO readonly_analyst;
GRANT SELECT ON task_comments TO readonly_analyst;
GRANT SELECT ON project_assignments TO readonly_analyst;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required INT;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(1000);
ALTER TABLE company_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE company_users ADD COLUMN office_location_city VARCHAR(100);
ALTER TABLE company_users ADD COLUMN hardware_inventory_ids TEXT;
ALTER TABLE company_users ADD COLUMN corporate_training_score INT;