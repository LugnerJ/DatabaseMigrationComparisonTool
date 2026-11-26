DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;
GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO projects (project_name, budget, start_date, end_date) VALUES ('Migration Alpha', 50000.00, '2023-01-01', '2024-01-01');
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Setup DB', 'Initialize schema', 1, 10);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Configure Roles', 'Set up user permissions', 2, 5);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Testing', 'Run unit tests', 3, 20);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Documentation', 'Write technical specs', 4, 15);
INSERT INTO project_tasks (project_id, title, description, priority, estimated_hours) VALUES (1, 'Deployment', 'Push to production', 5, 8);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Permissions applied.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Checking dependencies.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Tests running fine.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Everything looks good.');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(10);
ALTER TABLE users_metadata ADD COLUMN office_location VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN internal_id UUID;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE users_metadata ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users RENAME COLUMN is_active TO status_enabled;
ALTER TABLE projects RENAME COLUMN budget TO allocated_budget;
ALTER TABLE project_tasks RENAME COLUMN priority TO urgency_rank;
ALTER TABLE task_comments RENAME COLUMN comment_body TO content;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_title;
ALTER TABLE users_metadata RENAME COLUMN bio TO profile_summary;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE project_tasks RENAME TO work_tasks;
ALTER TABLE task_comments RENAME TO discussion_board;
ALTER TABLE project_assignments RENAME TO team_members;
ALTER TABLE users RENAME TO employee_registry;
ALTER TABLE employee_registry RENAME TO users;
ALTER TABLE users RENAME TO employee_registry;
ALTER TABLE employee_registry RENAME TO users;
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE users ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN education_level VARCHAR(50);
ALTER TABLE users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE users ADD COLUMN city VARCHAR(50);
ALTER TABLE users ADD COLUMN country VARCHAR(50);
ALTER TABLE users ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN equipment_id VARCHAR(50);
ALTER TABLE users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE users ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN language_skills TEXT;
ALTER TABLE users ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN travel_availability BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN sick_leave_accrued INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE users ADD COLUMN insurance_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN medical_notes TEXT;
ALTER TABLE users ADD COLUMN dietary_restrictions VARCHAR(100);
ALTER TABLE users ADD COLUMN shoe_size INTEGER;
ALTER TABLE users ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE users ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE users ADD COLUMN desk_location VARCHAR(20);
ALTER TABLE users ADD COLUMN building_access_key VARCHAR(50);
ALTER TABLE users ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN vehicle_plate_number VARCHAR(15);
ALTER TABLE users ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE users ADD COLUMN mentor_assigned INTEGER;
ALTER TABLE users ADD COLUMN hobby_interests TEXT;
ALTER TABLE users ADD COLUMN is_union_rep BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN total_hours_logged INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN years_of_service INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN is_intern BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN exit_interview_date DATE;
ALTER TABLE users ADD COLUMN termination_reason TEXT;
ALTER TABLE users ADD COLUMN rehirable BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN notes TEXT;