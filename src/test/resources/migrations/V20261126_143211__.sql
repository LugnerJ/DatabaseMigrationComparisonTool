DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('pm_admin', 'pm@company.com', 'Alice', 'Manager', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, department_id) VALUES ('dev_one', 'dev1@company.com', 'Bob', 'Developer', 1);
INSERT INTO projects (project_name, description, start_date, manager_id, status, priority_level) VALUES ('Database Migration', 'Migrate to PG 16', '2023-10-01', 1, 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Schema Design', 2, '2023-10-15', 20);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Operations', 'Building C', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building D', 200000.00);
INSERT INTO projects (project_name, description, start_date, manager_id, status, priority_level) VALUES ('Cloud Infra', 'Transition to cloud', '2023-11-01', 1, 'Planning', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'Networking', 2, '2023-11-20', 40);
INSERT INTO project_members (project_id, user_id, role_title, hours_allocated) VALUES (1, 2, 'Backend Developer', 120);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;

-- End of migration script logic for PostgreSQL 16