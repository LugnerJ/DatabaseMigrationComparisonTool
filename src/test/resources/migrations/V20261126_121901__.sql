DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    biography TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(50),
    established_date DATE,
    website_url VARCHAR(255)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INT NOT NULL REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    budget_allocation DECIMAL(15, 2),
    location_city VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL REFERENCES company_departments(department_id),
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_description VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES users(user_id),
    task_name VARCHAR(150) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    estimated_hours INT,
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON companies TO project_manager;
GRANT SELECT ON company_departments TO project_manager;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_members TO developer_role;

ALTER TABLE users ADD COLUMN IF NOT EXISTS middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(30);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN IF NOT EXISTS head_of_department VARCHAR(100);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO companies (company_name, industry) VALUES ('Global Tech', 'Software');
INSERT INTO company_departments (company_id, department_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO projects (department_id, project_name, status) VALUES (1, 'Database Migration', 'in_progress');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'John', 'Doe');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE project_name = 'Database Migration';
UPDATE project_tasks SET description = 'Defining tables and relations' WHERE task_name = 'Initial Schema Design';
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Cleanup', 'Remove old tables');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Backend Dev');
UPDATE project_tasks SET completion_percentage = 10 WHERE task_name = 'Initial Schema Design';
INSERT INTO projects (department_id, project_name) VALUES (1, 'Legacy Cleanup');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Review constraints');
INSERT INTO company_departments (company_id, department_name) VALUES (1, 'Human Resources');
INSERT INTO users (username, email) VALUES ('hr_user', 'hr@corp.com');
INSERT INTO user_profiles (user_id, first_name) VALUES (3, 'Jane');
UPDATE company_departments SET head_of_department = 'Sarah Connor' WHERE department_name = 'Engineering';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Security Audit');
UPDATE projects SET priority_level = 'High' WHERE project_name = 'Database Migration';
UPDATE companies SET tax_id = 'TAX-12345' WHERE company_name = 'Global Tech';
INSERT INTO projects (department_id, project_name) VALUES (1, 'Cloud Migration');
UPDATE project_tasks SET category = 'Infrastructure' WHERE task_name = 'Security Audit';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Documentation');
UPDATE project_tasks SET completion_percentage = 50 WHERE project_id = (SELECT project_id FROM projects WHERE project_name = 'Database Migration');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 1, 'Manager');
UPDATE users SET is_active = FALSE WHERE username = 'hr_user';
INSERT INTO users (username, email) VALUES ('external_con', 'ext@corp.com');
INSERT INTO user_profiles (user_id, first_name) VALUES (4, 'External');
UPDATE projects SET status = 'completed' WHERE project_name = 'Legacy Cleanup';
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Archive');
UPDATE projects SET end_date = CURRENT_DATE WHERE status = 'completed';
UPDATE project_tasks SET priority = 2 WHERE task_name = 'Documentation';
UPDATE companies SET website_url = 'https://globaltech.example.com' WHERE company_name = 'Global Tech';
INSERT INTO projects (department_id, project_name) VALUES (1, 'Frontend Redesign');
UPDATE users SET middle_name = 'R' WHERE username = 'admin_user';
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 1');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 2');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 3');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 4');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 5');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 6');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 7');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 8');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 9');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 10');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 11');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 12');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 13');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 14');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 15');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 16');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 17');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 18');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 19');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Audit Task 20')