DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    department VARCHAR(100),
    last_login TIMESTAMP,
    profile_summary TEXT,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    team_lead_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    region VARCHAR(50),
    team_type VARCHAR(50),
    max_capacity INT
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INT NOT NULL,
    user_id INT NOT NULL,
    join_date DATE,
    role_in_team VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (team_id) REFERENCES teams(team_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    team_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    estimated_hours INT,
    actual_hours INT,
    description TEXT,
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    assigned_to_user_id INT,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    severity VARCHAR(20),
    is_billable BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to_user_id) REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20),
    FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    assignment_role VARCHAR(100),
    allocated_percentage INT,
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@company.com', 'Admin', 'IT');
INSERT INTO teams (team_name, team_type) VALUES ('Alpha Team', 'Development');
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON users TO junior_developer;
GRANT SELECT, INSERT ON tasks TO junior_developer;
GRANT SELECT, INSERT ON task_comments TO junior_developer;
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE teams ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE users ADD COLUMN contact_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE teams ADD COLUMN mission_statement TEXT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimation_accuracy INT;
ALTER TABLE teams ADD COLUMN foundation_date DATE;
ALTER TABLE task_comments ADD COLUMN character_count INT;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE teams ADD COLUMN project_count INT;
ALTER TABLE task_comments ADD COLUMN mood_indicator VARCHAR(20);
ALTER TABLE users ADD COLUMN vacation_days INT;
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE tasks ADD COLUMN reference_number VARCHAR(100);
ALTER TABLE teams ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_score INT;
ALTER TABLE teams ADD COLUMN operational_cost NUMERIC(15,2);
ALTER TABLE task_comments ADD COLUMN spam_score INT;
ALTER TABLE users ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE teams ADD COLUMN is_active BOOLEAN;
ALTER TABLE task_comments ADD COLUMN version_number INT;
ALTER TABLE users ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE teams ADD COLUMN reporting_manager_id INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score INT;
ALTER TABLE users ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE teams ADD COLUMN team_icon_path TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;