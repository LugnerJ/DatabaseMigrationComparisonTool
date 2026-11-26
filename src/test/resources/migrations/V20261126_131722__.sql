DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS department_groups;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE department_groups (
    group_id SERIAL PRIMARY KEY,
    group_name VARCHAR(255) NOT NULL,
    internal_code INTEGER UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES department_groups(group_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assignment VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT NOT NULL,
    written_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO department_groups (group_name, internal_code) VALUES ('Engineering', 101), ('Marketing', 102), ('Finance', 103), ('Human Resources', 104), ('Operations', 105);
INSERT INTO system_users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1), ('bob', 'bob@company.com', 1), ('charlie', 'charlie@company.com', 2), ('dave', 'dave@company.com', 3), ('eve', 'eve@company.com', 4);
INSERT INTO user_projects (project_title, budget, start_date, end_date, owner_id) VALUES ('Alpha System', 50000.00, '2023-01-01', '2023-12-31', 1), ('Beta Portal', 75000.50, '2023-06-01', '2024-06-01', 2), ('Gamma Database', 120000.00, '2023-03-15', '2023-09-15', 1);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Setup DB', 'Initialize base schema', 5, 20), (1, 'Auth Module', 'Implement OAuth2', 4, 40), (2, 'Design UI', 'Wireframing pages', 3, 30), (3, 'Optimize Queries', 'Index analysis', 5, 15);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_projects ADD COLUMN project_status VARCHAR(20);
ALTER TABLE department_groups ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE system_users RENAME COLUMN bio TO user_biography;
ALTER TABLE user_projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE department_groups ADD COLUMN budget_cap NUMERIC(15,2);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_spent INTEGER DEFAULT 0;
ALTER TABLE user_projects ADD COLUMN region VARCHAR(50);
ALTER TABLE system_users ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE department_groups ADD COLUMN manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE user_projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE department_groups ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE task_comments ADD COLUMN flagged_content BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN final_evaluation TEXT;
ALTER TABLE user_projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE department_groups ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN verification_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE system_users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE department_groups ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE user_projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE system_users ADD COLUMN language_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE department_groups ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN exit_date DATE;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;