DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS client_info;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE client_info (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(255) NOT NULL,
    industry_sector VARCHAR(100),
    annual_revenue_usd NUMERIC(15, 2),
    headquarters_country VARCHAR(100),
    contact_email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_data (
    project_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_info(client_id),
    project_title VARCHAR(500) NOT NULL,
    project_code VARCHAR(50) UNIQUE,
    budget_allocation NUMERIC(15, 2),
    start_date DATE,
    deadline_date DATE,
    status_flag VARCHAR(50),
    priority_level INTEGER,
    description TEXT
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    team_lead_name VARCHAR(200),
    team_size INTEGER,
    department_origin VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    role_designation VARCHAR(100),
    employee_id VARCHAR(50) UNIQUE,
    hire_date DATE,
    access_clearance_level INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255),
    completion_percentage INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    is_milestone BOOLEAN,
    complexity_score INTEGER,
    notes TEXT
);

GRANT SELECT ON client_info TO analyst_user;
GRANT SELECT ON project_data TO analyst_user;
GRANT SELECT ON project_teams TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON client_info TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_data TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_teams TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_user;

INSERT INTO client_info (client_name, industry_sector, annual_revenue_usd) VALUES ('TechFlow Corp', 'Software', 5000000.00);
INSERT INTO client_info (client_name, industry_sector, annual_revenue_usd) VALUES ('GreenEnergy Co', 'Renewables', 12000000.50);
INSERT INTO client_info (client_name, industry_sector, annual_revenue_usd) VALUES ('GlobalLogistics Ltd', 'Transport', 850000.00);
INSERT INTO client_info (client_name, industry_sector, annual_revenue_usd) VALUES ('UrbanBuild Inc', 'Construction', 2500000.75);

INSERT INTO project_data (client_id, project_title, project_code, budget_allocation, status_flag) VALUES (1, 'Cloud Migration Phase 1', 'CLOUD-001', 150000.00, 'IN_PROGRESS');
INSERT INTO project_data (client_id, project_title, project_code, budget_allocation, status_flag) VALUES (2, 'Solar Farm Alpha', 'SOLAR-001', 4500000.00, 'PLANNING');
INSERT INTO project_data (client_id, project_title, project_code, budget_allocation, status_flag) VALUES (3, 'Fleet Management System', 'LOG-99', 75000.00, 'COMPLETED');
INSERT INTO project_data (client_id, project_title, project_code, budget_allocation, status_flag) VALUES (4, 'Metro Bridge Project', 'BRDG-01', 9900000.00, 'IN_PROGRESS');

INSERT INTO user_profiles (full_name, role_designation, employee_id, access_clearance_level) VALUES ('Alice Smith', 'Senior Developer', 'EMP-001', 3);
INSERT INTO user_profiles (full_name, role_designation, employee_id, access_clearance_level) VALUES ('Bob Jones', 'Project Manager', 'EMP-002', 5);
INSERT INTO user_profiles (full_name, role_designation, employee_id, access_clearance_level) VALUES ('Charlie Davis', 'Analyst', 'EMP-003', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage, estimated_hours) VALUES (1, 1, 'Server Setup', 100, 20.0);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage, estimated_hours) VALUES (1, 1, 'Data Migration Script', 50, 80.0);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage, estimated_hours) VALUES (2, 2, 'Site Selection', 90, 40.0);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, completion_percentage, estimated_hours) VALUES (3, 3, 'Initial Requirements Gathering', 100, 10.0);

ALTER TABLE client_info ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_data ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_teams ADD COLUMN last_audit_date DATE;
ALTER TABLE user_profiles ADD COLUMN internal_department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE client_info SET region_code = 'EMEA' WHERE client_name = 'TechFlow Corp';
UPDATE client_info SET region_code = 'APAC' WHERE client_name = 'GreenEnergy Co';
UPDATE client_info SET region_code = 'NA' WHERE client_name = 'GlobalLogistics Ltd';
UPDATE client_info SET region_code = 'NA' WHERE client_name = 'UrbanBuild Inc';

UPDATE project_data SET risk_rating = 2 WHERE project_code = 'CLOUD-001';
UPDATE project_data SET risk_rating = 1 WHERE project_code = 'SOLAR-001';
UPDATE project_data SET risk_rating = 3 WHERE project_code = 'LOG-99';
UPDATE project_data SET risk_rating = 4 WHERE project_code = 'BRDG-01';

UPDATE user_profiles SET internal_department = 'Engineering' WHERE role_designation = 'Senior Developer';
UPDATE user_profiles SET internal_department = 'Management' WHERE role_designation = 'Project Manager';
UPDATE user_profiles SET internal_department = 'Data Science' WHERE role_designation = 'Analyst';

UPDATE project_tasks SET priority_label = 'HIGH' WHERE estimated_hours > 50;
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE estimated_hours <= 50 AND estimated_hours > 20;
UPDATE project_tasks SET priority_label = 'LOW' WHERE estimated_hours <= 20;

CREATE INDEX idx_project_status ON project_data(status_flag);
CREATE INDEX idx_user_department ON user_profiles(internal_department);
CREATE INDEX idx_task_priority ON project_tasks(priority_label);
CREATE INDEX idx_client_region ON client_info(region_code);