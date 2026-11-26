DROP TABLE IF EXISTS user_project_mapping;
DROP TABLE IF EXISTS project_task_details;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS company_departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_limit DECIMAL(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    contact_email VARCHAR(255),
    region_id INTEGER,
    office_phone VARCHAR(20)
);
CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    login_name VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    email VARCHAR(255) NOT NULL,
    employment_date DATE DEFAULT CURRENT_DATE,
    salary_grade SMALLINT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    project_details TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES system_users(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0,
    category VARCHAR(100),
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_task_details (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_instructions TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_level VARCHAR(20) DEFAULT 'medium',
    created_by_user_id INTEGER,
    task_tag VARCHAR(50)
);
CREATE TABLE user_project_mapping (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    user_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_task_details TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_project_mapping TO manager_role;
GRANT SELECT ON company_departments TO worker_role;
GRANT SELECT ON system_users TO worker_role;
GRANT SELECT, UPDATE ON project_task_details TO worker_role;
GRANT SELECT ON company_projects TO worker_role;
GRANT SELECT ON user_project_mapping TO worker_role;
GRANT manager_role TO app_user_admin;
GRANT worker_role TO app_user_read;
INSERT INTO company_departments (department_id, dept_name, budget_limit, location_code) VALUES (1, 'Engineering', 500000.00, 'NYC');
INSERT INTO company_departments (department_id, dept_name, budget_limit, location_code) VALUES (2, 'Marketing', 250000.00, 'LA');
INSERT INTO system_users (user_id, login_name, password_hash, department_id, email, salary_grade) VALUES (1, 'admin_user', 'hash1', 1, 'admin@corp.com', 5);
INSERT INTO system_users (user_id, login_name, password_hash, department_id, email, salary_grade) VALUES (2, 'worker_one', 'hash2', 1, 'worker1@corp.com', 2);
INSERT INTO company_projects (project_id, title, project_details, manager_id, status, priority) VALUES (101, 'Cloud Migration', 'Migrate on-prem servers to cloud', 1, 'active', 10);
INSERT INTO company_projects (project_id, title, project_details, manager_id, status, priority) VALUES (102, 'Brand Refresh', 'Update global company branding', 1, 'planned', 5);
INSERT INTO project_task_details (task_id, project_id, title, estimated_hours, actual_hours, is_completed) VALUES (1001, 101, 'Data Backup', 10, 8, TRUE);
INSERT INTO project_task_details (task_id, project_id, title, estimated_hours, actual_hours, is_completed) VALUES (1002, 101, 'Provision VPC', 20, 0, FALSE);
INSERT INTO project_task_details (task_id, project_id, title, estimated_hours, actual_hours, is_completed) VALUES (1003, 102, 'Logo Design', 40, 45, TRUE);
INSERT INTO user_project_mapping (assignment_id, project_id, user_id, user_role) VALUES (1, 101, 2, 'Lead Developer');
INSERT INTO user_project_mapping (assignment_id, project_id, user_id, user_role) VALUES (2, 102, 2, 'Creative Support');
INSERT INTO company_departments (department_id, dept_name, budget_limit, location_code, contact_email, region_id) VALUES (3, 'HR', 100000.00, 'CHI', 'hr@corp.com', 10);
INSERT INTO system_users (user_id, login_name, password_hash, department_id, email, salary_grade, job_title) VALUES (3, 'hr_mgr', 'hash3', 3, 'hr@corp.com', 4, 'Manager');
UPDATE company_projects SET progress_percentage = 20 WHERE project_id = 101;
UPDATE project_task_details SET severity_level = 'high' WHERE task_id = 1002;
UPDATE company_departments SET contact_email = 'eng@corp.com' WHERE department_id = 1;
UPDATE system_users SET is_active = TRUE WHERE user_id = 1;
UPDATE user_project_mapping SET is_primary = TRUE WHERE assignment_id = 1;
INSERT INTO company_departments (department_id, dept_name, budget_limit, location_code, contact_email, region_id) VALUES (4, 'Sales', 300000.00, 'NYC', 'sales@corp.com', 20);
INSERT INTO system_users (user_id, login_name, password_hash, department_id, email, salary_grade, job_title) VALUES (4, 'sales_rep', 'hash4', 4, 'sales@corp.com', 3, 'Representative');
UPDATE company_projects SET archive_status = FALSE WHERE project_id = 101;
UPDATE project_task_details SET task_tag = 'infrastructure' WHERE task_id = 1002;
UPDATE system_users SET job_title = 'Director' WHERE user_id = 1;
UPDATE user_project_mapping SET notes = 'Primary lead for cloud migration' WHERE assignment_id = 1