DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata_info TEXT
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    employment_date DATE,
    salary_grade INTEGER,
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    details TEXT
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users_profiles(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;
INSERT INTO departments (name, code, metadata_info) VALUES ('Engineering', 'ENG', 'Core development team');
INSERT INTO departments (name, code, metadata_info) VALUES ('Marketing', 'MKT', 'Campaign and outreach');
INSERT INTO users_profiles (department_id, username, email, full_name, employment_date, salary_grade) VALUES (1, 'jdoe', 'jdoe@example.com', 'John Doe', '2023-01-10', 5);
INSERT INTO users_profiles (department_id, username, email, full_name, employment_date, salary_grade) VALUES (1, 'asmith', 'asmith@example.com', 'Alice Smith', '2023-02-15', 4);
INSERT INTO projects (owner_id, title, description, start_date, end_date, budget, status) VALUES (1, 'Cloud Migration', 'Migrating legacy systems', '2024-01-01', '2024-12-31', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, priority, details) VALUES (1, 2, 'Setup VPC', 1, 'Configure network routing');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Please ensure security groups are restricted.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
ALTER TABLE departments ADD COLUMN internal_contact_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
INSERT INTO departments (name, code, metadata_info, internal_contact_email) VALUES ('HR', 'HRD', 'Human Resources', 'hr@example.com');
INSERT INTO users_profiles (department_id, username, email, full_name, employment_date, salary_grade, secondary_email) VALUES (3, 'bwayne', 'bwayne@example.com', 'Bruce Wayne', '2022-11-01', 10, 'bruce@wayne.com');
INSERT INTO projects (owner_id, title, description, start_date, end_date, budget, status, progress_percentage) VALUES (3, 'Employee Review', 'Annual performance review', '2024-06-01', '2024-06-30', 5000.00, 'PLANNED', 0);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, priority, details, estimated_hours) VALUES (2, 3, 'Draft templates', 2, 'Create review forms', 20);
INSERT INTO task_comments (task_id, author_id, content, importance_level) VALUES (2, 3, 'Focus on KPIs', 3);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 3, 'Administrator');
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
INSERT INTO departments (name, code, metadata_info, internal_contact_email, location_city) VALUES ('Sales', 'SLS', 'Revenue generating', 'sales@example.com', 'New York');
INSERT INTO users_profiles (department_id, username, email, full_name, employment_date, salary_grade, secondary_email, phone_number) VALUES (3, 'ckent', 'ckent@example.com', 'Clark Kent', '2021-05-20', 6, 'clark@daily.com', '555-0199');
INSERT INTO projects (owner_id, title, description, start_date, end_date, budget, status, progress_percentage, priority_level) VALUES (1, 'Launch Product', 'Q3 Product launch', '2024-07-01', '2024-09-01', 15000.00, 'NOT_STARTED', 0, 'HIGH');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, priority, details, estimated_hours, blocker_reason) VALUES (3, 3, 'Market Analysis', 1, 'Analyze competitors', 40, 'Pending data access');
INSERT INTO task_comments (task_id, author_id, content, importance_level, reaction_code) VALUES (3, 3, 'Critical phase', 5, 101);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Manager');