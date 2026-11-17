DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_tags;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reader;

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    contact_email VARCHAR(255)
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    username VARCHAR(100) NOT NULL,
    full_name VARCHAR(255),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_data TEXT,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tags (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    tag_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_user_id INTEGER REFERENCES users_profiles(id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_type VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_reader;

INSERT INTO organizations (name, region_code, contact_email) VALUES ('Global Tech Solutions', 'US-WEST', 'admin@gts.example');
INSERT INTO organizations (name, region_code, contact_email) VALUES ('European Innovation Hub', 'EU-CENTRAL', 'contact@eih.example');

INSERT INTO users_profiles (org_id, username, full_name, is_admin) VALUES (1, 'jdoe', 'John Doe', TRUE);
INSERT INTO users_profiles (org_id, username, full_name) VALUES (1, 'asmith', 'Alice Smith');
INSERT INTO users_profiles (org_id, username, full_name) VALUES (2, 'mweber', 'Max Weber');

INSERT INTO projects (org_id, title, budget, status) VALUES (1, 'Cloud Migration Alpha', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (org_id, title, budget, status) VALUES (1, 'Security Audit Phase 1', 12000.50, 'PLANNED');
INSERT INTO projects (org_id, title, budget, status) VALUES (2, 'AI Research Initiative', 250000.00, 'ACTIVE');

INSERT INTO project_tasks (project_id, task_name, priority, details) VALUES (1, 'Initial Backup', 5, 'Perform full backup of legacy systems');
INSERT INTO project_tasks (project_id, task_name, priority, details) VALUES (1, 'Network Topology Review', 3, 'Document all ingress points');
INSERT INTO project_tasks (project_id, task_name, priority, details) VALUES (3, 'Data Cleaning', 4, 'Strip PII from training sets');

INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'LEAD');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 2, 'DEVELOPER');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (3, 3, 'RESEARCHER');

INSERT INTO project_tags (project_id, tag_name) VALUES (1, 'cloud');
INSERT INTO project_tags (project_id, tag_name) VALUES (1, 'migration');
INSERT INTO project_tags (project_id, tag_name) VALUES (3, 'ai');
INSERT INTO project_tags (project_id, tag_name) VALUES (3, 'research');

UPDATE projects SET status = 'COMPLETED' WHERE id = 2;
UPDATE users_profiles SET login_count = login_count + 1 WHERE username = 'jdoe';
UPDATE organizations SET name = 'Global Tech Enterprise' WHERE region_code = 'US-WEST';

CREATE INDEX idx_user_org ON users_profiles(org_id);
CREATE INDEX idx_project_org ON projects(org_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_user_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);

ALTER TABLE organizations ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE organizations ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tags ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

COMMENT ON TABLE organizations IS 'Main organizational entity';
COMMENT ON TABLE users_profiles IS 'User identity and configuration';
COMMENT ON TABLE projects IS 'Business initiatives';
COMMENT ON TABLE project_tasks IS 'Granular work items';
COMMENT ON TABLE project_members IS 'Staffing assignments';
COMMENT ON TABLE project_tags IS 'Categorization for reporting';

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Closing Report', 1);
UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 120 WHERE id = 3;

UPDATE projects SET priority_level = 1 WHERE status = 'IN_PROGRESS';
UPDATE projects SET priority_level = 2 WHERE status = 'PLANNED';
UPDATE projects SET priority_level = 3 WHERE status = 'ACTIVE';

INSERT INTO users_profiles (org_id, username, full_name, department) VALUES (2, 'kmeier', 'Karl Meier', 'Engineering');
INSERT INTO project_members (project_id, user_id, role_type, security_clearance_level) VALUES (3, 4, 'ENGINEER', 2);