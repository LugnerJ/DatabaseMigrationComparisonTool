DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation NUMERIC(15, 2),
    head_of_dept_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    full_name VARCHAR(200),
    hire_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    job_title VARCHAR(100),
    base_salary NUMERIC(12, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev;
DROP USER IF EXISTS alice_mgr;
DROP USER IF EXISTS bob_analyst;
DROP USER IF EXISTS charlie_dev;
CREATE USER alice_mgr WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER charlie_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_mgr;
GRANT analyst_role TO bob_analyst;
GRANT junior_dev TO charlie_dev;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON employee_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO company_departments (department_name, location_code, budget_allocation) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO company_departments (department_name, location_code, budget_allocation) VALUES ('Human Resources', 'HR-01', 150000.00);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_name, status, priority_level) VALUES ('Onboarding Portal', 'Pending', 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Setup Database Cluster', 40);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Migrate User Data', 80);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'Design Signup UI', 20);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'Review Security Policy', 10);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(20) DEFAULT 'DEPT-000';
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE users ADD COLUMN department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN tech_stack VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE employee_profiles ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_expiry DATE;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20) DEFAULT 'NONE';
ALTER TABLE employee_profiles ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE company_departments ADD COLUMN capacity INTEGER DEFAULT 50;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN secondary_department_id INTEGER REFERENCES company_departments(department_id);
ALTER TABLE project_tasks ADD COLUMN automated_test_pass BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE employee_profiles ADD COLUMN yearly_performance_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20) DEFAULT 'DEV';
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN primary_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN equipment_issued TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2) DEFAULT 0.00;