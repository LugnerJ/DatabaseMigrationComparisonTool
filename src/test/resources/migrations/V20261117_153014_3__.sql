DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    dept_id INTEGER REFERENCES departments(dept_id),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES system_users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    project_status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON system_users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Product', 'Building B', 300000.00);

INSERT INTO system_users (username, email, dept_id, is_admin) VALUES ('admin_user', 'admin@corp.com', 1, TRUE);
INSERT INTO system_users (username, email, dept_id, is_admin) VALUES ('dev_one', 'dev1@corp.com', 1, FALSE);

INSERT INTO projects (project_name, start_date, manager_id, dept_id, project_status) VALUES ('Alpha Phase', '2023-01-01', 1, 1, 'In Progress');
INSERT INTO projects (project_name, start_date, manager_id, dept_id, project_status) VALUES ('Beta Phase', '2023-06-01', 1, 2, 'Planning');

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, due_date) VALUES (1, 2, 'Setup development environment', 1, '2023-12-31 23:59:59');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, due_date) VALUES (1, 2, 'Implement database schema', 2, '2024-01-15 12:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, due_date) VALUES (2, 2, 'Draft requirements document', 3, '2024-02-01 09:00:00');

ALTER TABLE system_users ADD COLUMN employment_start_date DATE;
ALTER TABLE system_users ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE system_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE system_users ADD COLUMN home_address TEXT;
ALTER TABLE system_users ADD COLUMN city VARCHAR(100);
ALTER TABLE system_users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN country VARCHAR(100);
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN gender VARCHAR(20);
ALTER TABLE system_users ADD COLUMN date_of_birth DATE;
ALTER TABLE system_users ADD COLUMN ssn_last_four VARCHAR(4);
ALTER TABLE system_users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE system_users ADD COLUMN allergies TEXT;
ALTER TABLE system_users ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE system_users ADD COLUMN education_degree VARCHAR(255);
ALTER TABLE system_users ADD COLUMN graduation_year INTEGER;
ALTER TABLE system_users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE system_users ADD COLUMN skills_summary TEXT;
ALTER TABLE system_users ADD COLUMN hobbies TEXT;
ALTER TABLE system_users ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE system_users ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE system_users ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE system_users ADD COLUMN shoe_size NUMERIC(4,1);
ALTER TABLE system_users ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE system_users ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE system_users ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE system_users ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE system_users ADD COLUMN is_union_member BOOLEAN;
ALTER TABLE system_users ADD COLUMN direct_report_to INTEGER;
ALTER TABLE system_users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE system_users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN notice_period_days INTEGER;
ALTER TABLE system_users ADD COLUMN yearly_leave_quota INTEGER;
ALTER TABLE system_users ADD COLUMN vacation_days_taken INTEGER;
ALTER TABLE system_users ADD COLUMN sick_days_taken INTEGER;
ALTER TABLE system_users ADD COLUMN current_project_count INTEGER;
ALTER TABLE system_users ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE system_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE system_users ADD COLUMN training_completion_date DATE;
ALTER TABLE system_users ADD COLUMN performance_rating_last_year NUMERIC(3,2);
ALTER TABLE system_users ADD COLUMN last_promotion_date DATE;
ALTER TABLE system_users ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE system_users ADD COLUMN tax_bracket VARCHAR(10);
ALTER TABLE system_users ADD COLUMN benefits_package_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN life_insurance_amount NUMERIC(15,2);
ALTER TABLE system_users ADD COLUMN disability_insurance_code VARCHAR(20)