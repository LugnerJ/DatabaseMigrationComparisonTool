DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS organization_departments;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS readonly_analyst;

CREATE TABLE organization_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES organization_departments(department_id),
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary_grade INTEGER
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    bio_text TEXT,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_user_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_score INTEGER,
    due_date TIMESTAMP,
    status_code VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_name VARCHAR(255),
    posted_on TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_assigned VARCHAR(100),
    hours_allocated NUMERIC(10, 2)
);

CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE organization_departments TO application_admin;
GRANT ALL PRIVILEGES ON TABLE department_staff TO application_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO application_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO application_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO application_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_admin;

GRANT SELECT ON TABLE organization_departments TO readonly_analyst;
GRANT SELECT ON TABLE department_staff TO readonly_analyst;
GRANT SELECT ON TABLE user_profiles TO readonly_analyst;
GRANT SELECT ON TABLE projects TO readonly_analyst;
GRANT SELECT ON TABLE project_tasks TO readonly_analyst;
GRANT SELECT ON TABLE task_comments TO readonly_analyst;
GRANT SELECT ON TABLE project_assignments TO readonly_analyst;

ALTER TABLE organization_departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE organization_departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE organization_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE organization_departments ADD COLUMN tax_id_number VARCHAR(100);
ALTER TABLE organization_departments ADD COLUMN contact_number VARCHAR(50);

ALTER TABLE department_staff ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN performance_rating FLOAT;
ALTER TABLE department_staff ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE department_staff ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN certification_level VARCHAR(100);

ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN preference_theme VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN security_question_answer VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN timezone_offset INTEGER;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category_tag VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;

ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes_field TEXT;