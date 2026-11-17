DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255),
    dept_id INT REFERENCES departments(dept_id),
    hired_date DATE,
    performance_score INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    deadline DATE,
    manager_id INT REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    role_description VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    assigned_to INT REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT manager_role, analyst_role TO app_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Research', 250000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('Operations', 300000.00, 'Building C');

INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score) VALUES ('alice_dev', 'alice@company.com', 1, '2020-01-15', 95);
INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score) VALUES ('bob_analyst', 'bob@company.com', 2, '2021-03-22', 88);
INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score) VALUES ('charlie_ops', 'charlie@company.com', 3, '2019-11-05', 92);

INSERT INTO projects (project_name, start_date, deadline, manager_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, deadline, manager_id) VALUES ('Data Analysis', '2023-06-01', '2023-09-01', 2);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (1, 'Setup VPC', 1, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (1, 'Database Migration', 2, 1, 'Pending');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status) VALUES (2, 'Run ETL', 1, 2, 'Completed');

INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 2, 'Senior Analyst');

INSERT INTO organization_metadata (org_name) VALUES ('TechGlobal Corp');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE users_profiles ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE organization_metadata ADD COLUMN region VARCHAR(50);

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'RES-02' WHERE dept_name = 'Research';
UPDATE departments SET internal_code = 'OPS-03' WHERE dept_name = 'Operations';

UPDATE project_tasks SET estimated_hours = 40 WHERE priority = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE priority = 2;

UPDATE users_profiles SET active_status = TRUE;
UPDATE projects SET priority_level = 'High';
UPDATE organization_metadata SET region = 'North America';

INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('Sales', 150000.00, 'Building D', 'SAL-04');
INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('Marketing', 200000.00, 'Building E', 'MAR-05');
INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('HR', 100000.00, 'Building F', 'HR-06');
INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('Legal', 50000.00, 'Building G', 'LEG-07');
INSERT INTO departments (dept_name, budget, location, internal_code) VALUES ('Support', 120000.00, 'Building H', 'SUP-08');

INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score, active_status) VALUES ('dave_sales', 'dave@company.com', 4, '2022-05-10', 85, TRUE);
INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score, active_status) VALUES ('eve_market', 'eve@company.com', 5, '2022-06-15', 90, TRUE);
INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score, active_status) VALUES ('frank_hr', 'frank@company.com', 6, '2021-09-20', 91, TRUE);
INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score, active_status) VALUES ('grace_legal', 'grace@company.com', 7, '2020-12-01', 94, TRUE);
INSERT INTO users_profiles (username, email, dept_id, hired_date, performance_score, active_status) VALUES ('heidi_supp', 'heidi@company.com', 8, '2023-01-10', 87, TRUE);

INSERT INTO projects (project_name, start_date, deadline, manager_id, priority_level) VALUES ('Global Sales Expansion', '2024-01-01', '2024-12-31', 4, 'Critical');
INSERT INTO projects (project_name, start_date, deadline, manager_id, priority_level) VALUES ('Brand Awareness', '2024-02-01', '2024-08-01', 5, 'Medium');
INSERT INTO projects (project_name, start_date, deadline, manager_id, priority_level) VALUES ('HR Portal Upgrade', '2024-03-01', '2024-06-01', 6, 'High');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status, estimated_hours) VALUES (3, 'Analyze Market', 1, 4, 'Pending', 60);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status, estimated_hours) VALUES (4, 'Social Media Campaign', 2, 5, 'In Progress', 120);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to, status, estimated_hours) VALUES (5, 'UI Redesign', 3, 6, 'Pending', 200);

INSERT INTO project_members (project_id, user_id, role_description) VALUES (3, 4, 'Sales Lead');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (4, 5, 'Marketing Coordinator');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (5, 6, 'HR Consultant');

INSERT INTO organization_metadata (org_name, region, is_active) VALUES ('Legacy Solutions', 'Europe', TRUE);
INSERT INTO organization_metadata (org_name, region, is_active) VALUES ('Future Dynamics', 'Asia', TRUE);
INSERT INTO organization_metadata (org_name, region, is_active) VALUES ('Global Synergy', 'South America', TRUE);

ALTER TABLE organization_metadata ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN internal_phone VARCHAR(15);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_head_id INT REFERENCES users_profiles(user_id);

UPDATE projects SET budget_estimate = 100000.00 WHERE project_name = 'Cloud Migration';
UPDATE projects SET budget_estimate = 50000.00 WHERE project_name = 'Data Analysis';
UPDATE projects SET budget_estimate = 200000.00 WHERE project_name = 'Global Sales Expansion';
UPDATE projects SET budget_estimate = 75000.00 WHERE project_name = 'Brand Awareness';
UPDATE projects SET budget_estimate = 30000.00 WHERE project_name = 'HR Portal Upgrade';

UPDATE organization_metadata SET tax_id = 'TAX-001' WHERE org_name = 'TechGlobal Corp';
UPDATE organization_metadata SET tax_id = 'TAX-002' WHERE org_name = 'Legacy Solutions';
UPDATE organization_metadata SET tax_id = 'TAX-003' WHERE org_name = 'Future Dynamics';
UPDATE organization_metadata SET tax_id = 'TAX-004' WHERE org_name = 'Global Synergy';

UPDATE users_profiles SET internal_phone = 'X1001' WHERE username = 'alice_dev';
UPDATE users_profiles SET internal_phone = 'X1002' WHERE username = 'bob_analyst';
UPDATE users_profiles SET internal_phone = 'X1003' WHERE username = 'charlie_ops';
UPDATE users_profiles SET internal_phone = 'X1004' WHERE username = 'dave_sales';
UPDATE users_profiles SET internal_phone = 'X1005' WHERE username = 'eve_market';
UPDATE users_profiles SET internal_phone = 'X1006' WHERE username = 'frank_hr';
UPDATE users_profiles SET internal_phone = 'X1007' WHERE username = 'grace_legal';
UPDATE users_profiles SET internal_phone = 'X1008' WHERE username = 'heidi_supp';

UPDATE departments SET department_head_id = 1 WHERE dept_name = 'Engineering';
UPDATE departments SET department_head_id = 2 WHERE dept_name = 'Research';
UPDATE departments SET department_head_id = 3 WHERE dept_name = 'Operations';
UPDATE departments SET department_head_id = 4 WHERE dept_name = 'Sales';
UPDATE departments SET department_head_id = 5 WHERE dept_name = 'Marketing';
UPDATE departments SET department_head_id = 6 WHERE dept_name = 'HR';

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO analyst_role