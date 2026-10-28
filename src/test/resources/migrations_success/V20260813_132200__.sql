DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    user_group VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20),
    office_location VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    funding NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES system_users(user_id),
    department VARCHAR(100),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(10) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority SMALLINT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES system_users(user_id),
    estimated_hours INTEGER DEFAULT 0,
    complexity_score INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT ON TABLE system_users TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT, UPDATE ON TABLE tasks TO developer_user;
INSERT INTO system_users (username, email, user_group) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_one', 'dev1@corp.com', 'developer');
INSERT INTO projects (project_name, funding, status) VALUES ('Alpha System', 50000.00, 'active');
INSERT INTO projects (project_name, funding, status) VALUES ('Beta Integration', 75000.00, 'pending');
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize schema', 1, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Configure CI', 'Setup pipelines', 2, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'API Docs', 'Write openapi spec', 3, 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET priority_level = 5 WHERE status = 'active';
UPDATE tasks SET estimated_hours = 10 WHERE priority = 1;
UPDATE tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE tasks SET estimated_hours = 5 WHERE priority = 3;
INSERT INTO system_users (username, email, user_group) VALUES ('manager_jane', 'jane@corp.com', 'manager');
UPDATE projects SET manager_id = (SELECT user_id FROM system_users WHERE username = 'manager_jane') WHERE project_name = 'Alpha System';
INSERT INTO system_users (username, email, user_group) VALUES ('tester_one', 'test1@corp.com', 'tester');
INSERT INTO system_users (username, email, user_group) VALUES ('tester_two', 'test2@corp.com', 'tester');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_two', 'dev2@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_three', 'dev3@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('hr_user', 'hr@corp.com', 'hr');
INSERT INTO system_users (username, email, user_group) VALUES ('ops_user', 'ops@corp.com', 'ops');
INSERT INTO system_users (username, email, user_group) VALUES ('sales_user', 'sales@corp.com', 'sales');
INSERT INTO system_users (username, email, user_group) VALUES ('marketing_user', 'mkt@corp.com', 'marketing');
INSERT INTO system_users (username, email, user_group) VALUES ('support_user', 'sup@corp.com', 'support');
INSERT INTO system_users (username, email, user_group) VALUES ('finance_user', 'fin@corp.com', 'finance');
INSERT INTO system_users (username, email, user_group) VALUES ('audit_user', 'audit@corp.com', 'audit');
INSERT INTO system_users (username, email, user_group) VALUES ('security_user', 'sec@corp.com', 'security');
INSERT INTO system_users (username, email, user_group) VALUES ('legal_user', 'leg@corp.com', 'legal');
INSERT INTO system_users (username, email, user_group) VALUES ('product_user', 'prod@corp.com', 'product');
INSERT INTO system_users (username, email, user_group) VALUES ('design_user', 'des@corp.com', 'design');
INSERT INTO system_users (username, email, user_group) VALUES ('data_user', 'data@corp.com', 'data');
INSERT INTO system_users (username, email, user_group) VALUES ('research_user', 'res@corp.com', 'research');
INSERT INTO system_users (username, email, user_group) VALUES ('internal_user', 'int@corp.com', 'internal');
INSERT INTO system_users (username, email, user_group) VALUES ('guest_user', 'guest@corp.com', 'guest');
INSERT INTO system_users (username, email, user_group) VALUES ('bot_user', 'bot@corp.com', 'bot');
INSERT INTO system_users (username, email, user_group) VALUES ('external_user', 'ext@corp.com', 'external');
INSERT INTO system_users (username, email, user_group) VALUES ('partner_user', 'part@corp.com', 'partner');
INSERT INTO system_users (username, email, user_group) VALUES ('vendor_user', 'vend@corp.com', 'vendor');
INSERT INTO system_users (username, email, user_group) VALUES ('consultant_user', 'cons@corp.com', 'consultant');
INSERT INTO system_users (username, email, user_group) VALUES ('owner_user', 'own@corp.com', 'owner');
INSERT INTO system_users (username, email, user_group) VALUES ('client_user', 'client@corp.com', 'client');
INSERT INTO system_users (username, email, user_group) VALUES ('provider_user', 'prov@corp.com', 'provider');
INSERT INTO system_users (username, email, user_group) VALUES ('supervisor_user', 'super@corp.com', 'supervisor');
INSERT INTO system_users (username, email, user_group) VALUES ('director_user', 'dir@corp.com', 'director');
INSERT INTO system_users (username, email, user_group) VALUES ('vp_user', 'vp@corp.com', 'vp');
INSERT INTO system_users (username, email, user_group) VALUES ('ceo_user', 'ceo@corp.com', 'ceo');
INSERT INTO system_users (username, email, user_group) VALUES ('cfo_user', 'cfo@corp.com', 'cfo');
INSERT INTO system_users (username, email, user_group) VALUES ('cto_user', 'cto@corp.com', 'cto');
INSERT INTO system_users (username, email, user_group) VALUES ('coo_user', 'coo@corp.com', 'coo');
INSERT INTO system_users (username, email, user_group) VALUES ('cmo_user', 'cmo@corp.com', 'cmo');
INSERT INTO system_users (username, email, user_group) VALUES ('cio_user', 'cio@corp.com', 'cio');
INSERT INTO system_users (username, email, user_group) VALUES ('cdo_user', 'cdo@corp.com', 'cdo');
INSERT INTO system_users (username, email, user_group) VALUES ('clo_user', 'clo@corp.com', 'clo');
INSERT INTO system_users (username, email, user_group) VALUES ('ciso_user', 'ciso@corp.com', 'ciso');
INSERT INTO system_users (username, email, user_group) VALUES ('chro_user', 'chro@corp.com', 'chro');
INSERT INTO system_users (username, email, user_group) VALUES ('cso_user', 'cso@corp.com', 'cso');
INSERT INTO system_users (username, email, user_group) VALUES ('cpo_user', 'cpo@corp.com', 'cpo');
INSERT INTO system_users (username, email, user_group) VALUES ('cro_user', 'cro@corp.com', 'cro');
INSERT INTO system_users (username, email, user_group) VALUES ('csro_user', 'csro@corp.com', 'csro');
INSERT INTO system_users (username, email, user_group) VALUES ('cgo_user', 'cgo@corp.com', 'cgo');
INSERT INTO system_users (username, email, user_group) VALUES ('cio_other', 'cio2@corp.com', 'cio');
INSERT INTO system_users (username, email, user_group) VALUES ('cdo_other', 'cdo2@corp.com', 'cdo');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_four', 'dev4@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_five', 'dev5@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_six', 'dev6@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_seven', 'dev7@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_eight', 'dev8@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_nine', 'dev9@corp.com', 'developer');
INSERT INTO system_users (username, email, user_group) VALUES ('dev_ten', 'dev10@corp.com', 'developer');
UPDATE projects SET funding = funding * 1.1 WHERE status = 'active';
DELETE FROM project_members WHERE role = 'N/A';
UPDATE tasks SET complexity_score = priority * 2 WHERE title LIKE 'Setup%';
UPDATE tasks SET complexity_score = 1 WHERE title NOT LIKE 'Setup%';
UPDATE projects SET department = 'Engineering' WHERE project_name LIKE 'Alpha%';
UPDATE projects SET department = 'Operations' WHERE project_name LIKE 'Beta%';
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Beta Test', 'QA integration', 1, 3);
UPDATE system_users SET bio = 'Senior developer' WHERE username = 'dev_one';
UPDATE system_users SET bio = 'Product lead' WHERE username = 'manager_jane';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE project_name = 'Alpha System';
UPDATE projects SET is_confidential = TRUE WHERE funding > 60000;
INSERT INTO system_users (username, email, user_group) VALUES ('temp_user_1', 'temp1@corp.com', 'temp');
INSERT INTO system_users (username, email, user_group) VALUES ('temp_user_2', 'temp2@corp.com', 'temp');
INSERT INTO system_users (username, email, user_group) VALUES ('temp_user_3', 'temp3@corp.com', 'temp');
INSERT INTO system_users (username, email, user_group) VALUES ('temp_user_4', 'temp4@corp.com', 'temp');
INSERT INTO system_users (username, email, user_group) VALUES ('temp_user_5', 'temp5@corp.com', 'temp');
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE priority = 1;
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '14 days' WHERE priority = 2;
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '21 days' WHERE priority = 3;
UPDATE project_members SET is_lead = TRUE WHERE role = 'Lead';
UPDATE system_users SET office_location = 'HQ-Building-A' WHERE user_group = 'manager';
UPDATE system_users SET office_location = 'HQ-Building-B' WHERE user_group = 'developer';
UPDATE projects SET project_code = 'ALPH01' WHERE project_name = 'Alpha System';
UPDATE projects SET project_code = 'BETA02' WHERE project_name = 'Beta Integration'