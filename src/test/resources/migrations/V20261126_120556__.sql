DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    manager_name VARCHAR(255)
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE,
    salary_grade INTEGER,
    access_level INTEGER DEFAULT 1,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferred_language VARCHAR(10),
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES user_profiles(id),
    department_id INTEGER REFERENCES departments(id),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_public BOOLEAN DEFAULT FALSE,
    milestone_count INTEGER DEFAULT 0,
    tags TEXT[]
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    effort_estimate INTEGER,
    dependencies_id INTEGER,
    category VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

INSERT INTO departments (name, code, office_location, budget_limit, manager_name) VALUES ('Engineering', 'ENG01', 'Building A', 500000.00, 'Alice');
INSERT INTO departments (name, code, office_location, budget_limit, manager_name) VALUES ('Research', 'RES02', 'Building B', 750000.00, 'Bob');
INSERT INTO departments (name, code, office_location, budget_limit, manager_name) VALUES ('Marketing', 'MKT03', 'Building C', 300000.00, 'Charlie');
INSERT INTO departments (name, code, office_location, budget_limit, manager_name) VALUES ('Human Resources', 'HR04', 'Building D', 200000.00, 'Diana');
INSERT INTO departments (name, code, office_location, budget_limit, manager_name) VALUES ('Legal', 'LEG05', 'Building E', 150000.00, 'Edward');

INSERT INTO user_profiles (username, email, department_id, first_name, last_name, employment_date) VALUES ('jdoe', 'jdoe@example.com', 1, 'John', 'Doe', '2023-01-01');
INSERT INTO user_profiles (username, email, department_id, first_name, last_name, employment_date) VALUES ('asmith', 'asmith@example.com', 2, 'Anna', 'Smith', '2023-02-15');
INSERT INTO user_profiles (username, email, department_id, first_name, last_name, employment_date) VALUES ('bwayne', 'bwayne@example.com', 1, 'Bruce', 'Wayne', '2023-03-10');

INSERT INTO projects (title, description, status, start_date, priority, owner_id, department_id) VALUES ('Alpha', 'Initial migration', 'ACTIVE', '2024-01-01', 1, 1, 1);
INSERT INTO projects (title, description, status, start_date, priority, owner_id, department_id) VALUES ('Beta', 'Data cleanup', 'PENDING', '2024-02-01', 2, 2, 2);
INSERT INTO projects (title, description, status, start_date, priority, owner_id, department_id) VALUES ('Gamma', 'Cloud expansion', 'ACTIVE', '2024-03-01', 3, 3, 1);

INSERT INTO project_tasks (project_id, assignee_id, title, due_date) VALUES (1, 1, 'Set up db', '2024-04-01');
INSERT INTO project_tasks (project_id, assignee_id, title, due_date) VALUES (1, 3, 'Run migrations', '2024-04-05');
INSERT INTO project_tasks (project_id, assignee_id, title, due_date) VALUES (2, 2, 'Analyze logs', '2024-04-10');
INSERT INTO project_tasks (project_id, assignee_id, title, due_date) VALUES (3, 1, 'Provision servers', '2024-05-01');

ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN reporting_period VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(12, 2);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN skills TEXT[];
ALTER TABLE user_profiles ADD COLUMN certifications TEXT[];
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN revision_notes TEXT;