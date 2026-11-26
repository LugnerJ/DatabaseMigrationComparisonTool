DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INT NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comp FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    full_name VARCHAR(255),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    zip_code VARCHAR(20),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    description TEXT,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES company_departments(department_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_u FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    assigned_to INT,
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INT,
    CONSTRAINT fk_p FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_ua FOREIGN KEY (assigned_to) REFERENCES application_users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;

INSERT INTO companies (name, tax_id, notes) VALUES ('Tech Corp', 'TC12345', 'Primary entity');
INSERT INTO company_departments (company_id, department_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, full_name, city) VALUES (1, 'System Administrator', 'New York');
INSERT INTO projects (department_id, title, priority) VALUES (1, 'Migration Alpha', 10);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Setup DB', 5);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Configure Networking', 8);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Security Audit', 10);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Load Testing', 7);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Documentation', 3);

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE application_users ADD COLUMN status_code INT DEFAULT 1;
ALTER TABLE companies ADD COLUMN region VARCHAR(50) DEFAULT 'North America';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN department_id INT;

INSERT INTO application_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO application_users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Contributor');
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Fix Bug A', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Fix Bug B', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Refactor UI', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Patch DB', 9);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Unit Tests', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Integration Tests', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'E2E Tests', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'User Testing', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Deploy', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Cleanup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Maintenance', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Review', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Backup', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Restore Check', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Security Hardening', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Compliance Report', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Policy Update', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Logging Setup', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Monitoring', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Alerting', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Cache Warmup', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Optimization', 7);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Schema Validation', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Data Migration', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Archive', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Final Signoff', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Post-Mortem', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Internal Demo', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Client Demo', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Handover', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Support Setup', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Feedback Loop', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Knowledge Base', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Training', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'User Manual', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'API Docs', 7);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Changelog', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Versioning', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Release Notes', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Build Script', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'CI Pipeline', 9);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'CD Pipeline', 9);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Staging Env', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Prod Env', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Secret Rotation', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Certificate Renewal', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Traffic Analysis', 6);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Load Balancing', 7);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Scaling Policy', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Auto-Scaling Test', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Failover Strategy', 9);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Disaster Recovery', 10);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Redundancy Check', 4);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Cleanup Tasks', 2);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Final Report', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Archive Logs', 3);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 2, 'Close Projects', 1);
INSERT INTO project_tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 3, 'Sign Off', 1);