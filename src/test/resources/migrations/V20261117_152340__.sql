DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    employment_date DATE,
    salary_grade INTEGER,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES user_profiles(id),
    department_id INTEGER REFERENCES departments(id),
    external_ref_id VARCHAR(100),
    archived BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    risk_score INTEGER,
    compliance_required BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER,
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    dependency_task_id INTEGER,
    creation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completion_timestamp TIMESTAMP,
    task_category VARCHAR(100),
    resource_cost INTEGER,
    approval_status VARCHAR(50) DEFAULT 'pending',
    tag_list TEXT,
    version_number INTEGER DEFAULT 1,
    is_urgent BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN certification_date DATE;
ALTER TABLE projects ADD COLUMN version_string VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;

INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SAL', 'Building B');
INSERT INTO user_profiles (username, email, department_id, first_name) VALUES ('admin_user', 'admin@corp.com', 1, 'Admin');
INSERT INTO projects (title, status, priority) VALUES ('Cloud Migration', 'in-progress', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_level) VALUES (1, 'Initial Setup', 5);

INSERT INTO departments (name, code, office_location) VALUES ('HR', 'HRM', 'Building C');
INSERT INTO user_profiles (username, email, department_id, first_name) VALUES ('hr_user', 'hr@corp.com', 3, 'John');
INSERT INTO projects (title, status, priority) VALUES ('Recruitment Drive', 'planning', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_level) VALUES (2, 'Job Posting', 2);

INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building D');
INSERT INTO user_profiles (username, email, department_id, first_name) VALUES ('mkt_user', 'mkt@corp.com', 4, 'Sarah');
INSERT INTO projects (title, status, priority) VALUES ('Brand Refresh', 'active', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_level) VALUES (3, 'Logo Redesign', 8);

INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building E');
INSERT INTO user_profiles (username, email, department_id, first_name) VALUES ('fin_user', 'fin@corp.com', 5, 'Bob');
INSERT INTO projects (title, status, priority) VALUES ('Audit Q4', 'not-started', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_level) VALUES (4, 'Verify Invoices', 9);

INSERT INTO departments (name, code, office_location) VALUES ('IT Support', 'ITS', 'Building F');
INSERT INTO user_profiles (username, email, department_id, first_name) VALUES ('it_user', 'it@corp.com', 6, 'Alice');
INSERT INTO projects (title, status, priority) VALUES ('Hardware Refresh', 'active', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_level) VALUES (5, 'Ordering Laptops', 3);

INSERT INTO departments (name, code, office_location) VALUES ('Legal', 'LEG', 'Building G');
INSERT INTO user_profiles (username, email, department_id, first_name) VALUES ('legal_user', 'legal@corp.com', 7, 'Mike');
INSERT INTO projects (title, status, priority) VALUES ('Contract Review', 'active', 1);
INSERT INTO project_tasks (project_id, task_name, complexity_level) VALUES (6, 'Sign NDAs', 4);