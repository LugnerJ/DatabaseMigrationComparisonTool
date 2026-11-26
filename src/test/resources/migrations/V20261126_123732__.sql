DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user_dev;
DROP USER IF EXISTS application_user_prod;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    org_code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    dept_lead VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    fiscal_year INT
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    email VARCHAR(255),
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    rank_level INT DEFAULT 1,
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES user_profiles(user_id),
    priority INT,
    confidential BOOLEAN DEFAULT FALSE,
    tags TEXT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES user_profiles(user_id),
    task_description TEXT,
    estimated_hours INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_type VARCHAR(50)
);

CREATE USER application_user_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO application_user_dev;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_dev;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user_dev;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_dev;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_dev;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_dev;

GRANT SELECT ON organizations TO application_user_prod;
GRANT SELECT ON departments TO application_user_prod;
GRANT SELECT ON user_profiles TO application_user_prod;
GRANT SELECT ON projects TO application_user_prod;
GRANT SELECT ON project_members TO application_user_prod;
GRANT SELECT ON project_tasks TO application_user_prod;

INSERT INTO organizations (org_id, org_name, org_code) VALUES (1, 'Global Tech Solutions', 'GTS01');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (1, 1, 'Engineering', 'Alice Smith');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (1, 'asmith', 'Alice Smith', 1);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (1, 'Migration Project', 1);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (1, 1, 1, 'Initial Setup');

ALTER TABLE organizations ADD COLUMN region VARCHAR(100);
ALTER TABLE organizations ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INT;

INSERT INTO organizations (org_id, org_name, org_code) VALUES (2, 'Local Service Inc', 'LSI02');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (2, 2, 'Operations', 'Bob Jones');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (2, 'bjones', 'Bob Jones', 2);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (2, 'Maintenance Plan', 2);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (2, 2, 2, 'Audit System');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (3, 'Data Dynamics', 'DD03');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (3, 3, 'Analytics', 'Charlie Brown');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (3, 'cbrown', 'Charlie Brown', 3);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (3, 'Insight Engine', 3);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (3, 3, 3, 'Data Cleanup');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (4, 'Cloud Nexus', 'CN04');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (4, 4, 'CloudOps', 'Diana Prince');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (4, 'dprince', 'Diana Prince', 4);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (4, 'Scaling Cluster', 4);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (4, 4, 4, 'Optimize Load Balancer');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (5, 'Hyper Systems', 'HS05');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (5, 5, 'R&D', 'Edward Norton');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (5, 'enorton', 'Edward Norton', 5);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (5, 'AI Discovery', 5);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (5, 5, 5, 'Train Neural Network');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (6, 'Prime Logistics', 'PL06');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (6, 6, 'Logistics', 'Frank Castle');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (6, 'fcastle', 'Frank Castle', 6);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (6, 'Supply Chain Map', 6);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (6, 6, 6, 'Map Route Planning');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (7, 'Secure Net', 'SN07');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (7, 7, 'Security', 'Grace Hopper');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (7, 'ghopper', 'Grace Hopper', 7);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (7, 'Encryption Suite', 7);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (7, 7, 7, 'Rotate Certificates');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (8, 'Green Energy', 'GE08');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (8, 8, 'Sustainability', 'Henry Ford');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (8, 'hford', 'Henry Ford', 8);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (8, 'Solar Array', 8);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (8, 8, 8, 'Install Panels');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (9, 'Visionary Media', 'VM09');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (9, 9, 'Creative', 'Iris West');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (9, 'iwest', 'Iris West', 9);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (9, 'Brand Rehaul', 9);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (9, 9, 9, 'Design Assets');

INSERT INTO organizations (org_id, org_name, org_code) VALUES (10, 'Health Prime', 'HP10');
INSERT INTO departments (dept_id, org_id, dept_name, dept_lead) VALUES (10, 10, 'Medical', 'John Doe');
INSERT INTO user_profiles (user_id, username, full_name, dept_id) VALUES (10, 'jdoe', 'John Doe', 10);
INSERT INTO projects (project_id, project_name, owner_id) VALUES (10, 'EHR Integration', 10);
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_description) VALUES (10, 10, 10, 'Security Compliance');