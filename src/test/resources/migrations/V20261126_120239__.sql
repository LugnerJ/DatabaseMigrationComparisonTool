DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_divisions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_date TIMESTAMP WITH TIME ZONE,
    security_clearance_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography_text TEXT,
    date_of_birth DATE,
    employee_id VARCHAR(50)
);

CREATE TABLE company_divisions (
    division_id SERIAL PRIMARY KEY,
    division_name VARCHAR(150) NOT NULL,
    division_region VARCHAR(100),
    division_code VARCHAR(10)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    division_id INTEGER REFERENCES company_divisions(division_id),
    department_name VARCHAR(150) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    head_of_department_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_rating INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_title VARCHAR(200),
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    estimated_hours NUMERIC(10, 2),
    task_sequence_number INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(100),
    hours_allocated NUMERIC(10, 2)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst_user;

ALTER TABLE system_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by_user_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(200);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(150);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS department_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE company_divisions ADD COLUMN IF NOT EXISTS manager_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE company_divisions ADD COLUMN IF NOT EXISTS contact_phone VARCHAR(30);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS assignment_end_date DATE;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;

INSERT INTO company_divisions (division_name, division_region, division_code) VALUES ('Global Tech', 'North America', 'GT-NA');
INSERT INTO company_divisions (division_name, division_region, division_code) VALUES ('Logistics Ops', 'Europe', 'LO-EU');
INSERT INTO company_departments (division_id, department_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO company_departments (division_id, department_name, budget_allocation) VALUES (1, 'Research', 250000.00);
INSERT INTO projects (project_name, department_id, start_date, project_status, priority_rating) VALUES ('Cloud Migration', 1, '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_name, department_id, start_date, project_status, priority_rating) VALUES ('Legacy Cleanup', 2, '2023-02-01', 'Planned', 3);
INSERT INTO system_users (username, email_address) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email_address) VALUES ('analyst_one', 'analyst@corp.com');
INSERT INTO user_profiles (user_id, first_name, last_name, job_title) VALUES (1, 'John', 'Doe', 'Manager');
INSERT INTO user_profiles (user_id, first_name, last_name, job_title) VALUES (2, 'Jane', 'Smith', 'Data Scientist');