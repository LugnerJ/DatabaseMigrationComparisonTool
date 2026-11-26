DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS developer_role;
DROP USER IF EXISTS analyst_role;
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data TEXT,
    department_id INTEGER,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status_code VARCHAR(20),
    progress_percentage INTEGER,
    details TEXT
);
INSERT INTO users (username, email, department_id) VALUES ('admin', 'admin@sys.local', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_user', 'dev@sys.local', 2);
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in_progress');
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Initialize Schema', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Setup Security', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Review Logs', 'pending', 10);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Clean Cache', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Update Docs', 'done', 100);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Verify Auth', 'open', 5);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Test Connectivity', 'done', 100);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Patch Vulnerabilities', 'pending', 20);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Optimize Queries', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Prepare Backup', 'in_progress', 50);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Audit Access', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Configure Nginx', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Deploy Agent', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Scale Workers', 'pending', 10);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Setup Dashboard', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Enable Metrics', 'in_progress', 40);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Validate Inputs', 'done', 100);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Fix Formatting', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Refactor Code', 'open', 0);
INSERT INTO project_tasks (task_title, status_code, progress_percentage) VALUES ('Final Review', 'pending', 0);
GRANT SELECT ON users TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 TEXT;
ALTER TABLE users ADD COLUMN address_line2 TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE project_tasks ADD COLUMN external_note TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_sync_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN remote_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN source_system VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN client_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN vendor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN contract_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN invoice_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_tasks ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN country_code CHAR(2);
ALTER TABLE project_tasks ADD COLUMN language_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN locale VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN encoding VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN compression_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN retention_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN regulatory_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN alert_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN heartbeat_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN auto_delete_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archive_path TEXT;
ALTER TABLE project_tasks ADD COLUMN checksum VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN signature VARCHAR(255)