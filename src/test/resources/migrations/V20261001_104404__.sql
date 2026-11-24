DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_items;
DROP TABLE IF EXISTS board_columns;
DROP TABLE IF EXISTS project_boards;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS tenant_companies;
DROP TABLE IF EXISTS system_event_logs;

DROP ROLE IF EXISTS migration_reporting_user;
DROP ROLE IF EXISTS migration_app_user;
DROP ROLE IF EXISTS migration_audit_user;

CREATE ROLE migration_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenant_companies (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE NOT NULL,
    domain_name VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    license_tier VARCHAR(50) DEFAULT 'standard',
    max_users INT DEFAULT 100,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_accounts (
    id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL REFERENCES tenant_companies(id) ON DELETE CASCADE,
    username VARCHAR(150) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_type VARCHAR(50) DEFAULT 'member',
    failed_attempts INT DEFAULT 0,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_boards (
    id SERIAL PRIMARY KEY,
    tenant_id INT NOT NULL REFERENCES tenant_companies(id) ON DELETE CASCADE,
    board_name VARCHAR(200) NOT NULL,
    description TEXT,
    project_status VARCHAR(50) DEFAULT 'planning',
    budget NUMERIC(15,2) DEFAULT 0.00,
    estimated_revenue NUMERIC(15,2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE board_columns (
    id SERIAL PRIMARY KEY,
    board_id INT NOT NULL REFERENCES project_boards(id) ON DELETE CASCADE,
    column_name VARCHAR(100) NOT NULL,
    display_order INT DEFAULT 0,
    wip_limit INT DEFAULT 10,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_items (
    id SERIAL PRIMARY KEY,
    column_id INT NOT NULL REFERENCES board_columns(id) ON DELETE CASCADE,
    creator_id INT NOT NULL REFERENCES user_accounts(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INT DEFAULT 2,
    due_date TIMESTAMP,
    estimated_hours NUMERIC(6,2) DEFAULT 0.00,
    actual_hours NUMERIC(6,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    task_id INT NOT NULL REFERENCES task_items(id) ON DELETE CASCADE,
    user_id INT NOT NULL REFERENCES user_accounts(id) ON DELETE CASCADE,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, user_id)
);

CREATE TABLE work_logs (
    id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES task_items(id) ON DELETE CASCADE,
    user_id INT NOT NULL REFERENCES user_accounts(id) ON DELETE CASCADE,
    hours_spent NUMERIC(6,2) NOT NULL,
    log_date DATE NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_event_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    severity_level VARCHAR(20) DEFAULT 'INFO',
    message TEXT NOT NULL,
    triggered_by_user_id INT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE tenant_companies ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_accounts ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO tenant_companies (company_name, registration_number, domain_name, license_tier, max_users) VALUES 
('Acme Corporation', 'ACME-998822', 'acme.com', 'enterprise', 500),
('Globex Industries', 'GLOB-773311', 'globex.io', 'professional', 250),
('Initech LLC', 'INIT-445566', 'initech.net', 'standard', 50),
('Umbrella Corp', 'UMBR-001122', 'umbrella.corp', 'enterprise', 1000);

INSERT INTO user_accounts (tenant_id, username, email, password_hash, first_name, last_name, role_type) VALUES
(1, 'jsmith', 'j.smith@acme.com', '$2b$12$6K8J3kLg2MopQqW', 'John', 'Smith', 'administrator'),
(1, 'ajones', 'a.jones@acme.com', '$2b$12$6K8J3kLg2MopQqW', 'Alice', 'Jones', 'member'),
(2, 'hsimpson', 'h.simpson@globex.io', '$2b$12$6K8J3kLg2MopQqW', 'Homer', 'Simpson', 'member'),
(2, 'hscorpio', 'h.scorpio@globex.io', '$2b$12$6K8J3kLg2MopQqW', 'Hank', 'Scorpio', 'administrator'),
(3, 'pgibbons', 'p.gibbons@initech.net', '$2b$12$6K8J3kLg2MopQqW', 'Peter', 'Gibbons', 'member'),
(3, 'mbolton', 'm.bolton@initech.net', '$2b$12$6K8J3kLg2MopQqW', 'Michael', 'Bolton', 'member'),
(4, 'awesker', 'a.wesker@umbrella.corp', '$2b$12$6K8J3kLg2MopQqW', 'Albert', 'Wesker', 'administrator');

INSERT INTO project_boards (tenant_id, board_name, description, project_status, budget, estimated_revenue, start_date, end_date) VALUES
(1, 'Acme Website Redesign', 'Complete redesign of the corporate website using modern stacks.', 'in_progress', 50000.00, 75000.00, '2024-01-15', '2024-06-30'),
(1, 'ERP Integration', 'Integrating legacy CRM system with the new ERP platform.', 'planning', 120000.00, 180000.00, '2024-03-01', '2024-12-31'),
(2, 'Project Arcturus', 'Developing high-energy power source for global operations.', 'in_progress', 15000000.00, 45000000.00, '2023-05-01', '2025-12-31'),
(3, 'Y2K Remediation', 'Fixing year 2000 compliance issues on legacy banking software.', 'completed', 85000.00, 110000.00, '1999-01-01', '1999-12-31'),
(4, 'T-Virus Research', 'Strictly confidential biotechnology engineering initiative.', 'active', 250000000.00, 990000000.00, '2020-01-01', '2030-12-31');

INSERT INTO board_columns (board_id, column_name, display_order, wip_limit) VALUES
(1, 'Backlog', 0, 50),
(1, 'In Progress', 1, 5),
(1, 'QA Review', 2, 3),
(1, 'Done', 3, 100),
(3, 'Legacy Code Assessment', 0, 10),
(3, 'Refactoring', 1, 5),
(3, 'Validation Testing', 2, 5),
(3, 'Deployed', 3, 100),
(5, 'Isolation Phase', 0, 10),
(5, 'Synthesis Phase', 1, 5),
(5, 'Testing Phase', 2, 5),
(5, 'Archived Results', 3, 1000);

INSERT INTO task_items (column_id, creator_id, title, description, priority_level, due_date, estimated_hours) VALUES
(1, 1, 'Draft Wireframes', 'Create initial design wireframes for homepage and contact page.', 1, '2024-02-15 18:00:00', 16.00),
(2, 2, 'Setup Tailwind CSS', 'Initialize repository and configure styling framework.', 2, '2024-02-28 12:00:00', 8.00),
(2, 1, 'Configure Database Migrations', 'Define initial schema structures for the application.', 3, '2024-02-10 17:00:00', 24.00),
(5, 5, 'Inventory COBOL modules', 'Identify all files referencing year or date computations.', 3, '1999-03-31 23:59:59', 120.00),
(6, 6, 'Patch date comparisons', 'Replace 2-digit years with 4-digit years in core scripts.', 3, '1999-08-31 23:59:59', 240.00),
(9, 7, 'Isolate Progenitor strain', 'Extract and purify the base cellular strain for testing.', 3, '2021-06-01 08:00:00', 2000.00);

INSERT INTO task_assignments (task_id, user_id) VALUES
(1, 2),
(2, 2),
(3, 1),
(4, 5),
(4, 6),
(5, 6),
(6, 7);

INSERT INTO work_logs (task_id, user_id, hours_spent, log_date, notes) VALUES
(1, 2, 4.50, '2024-02-10', 'Created basic wireframe layout for the desktop landing page.'),
(1, 2, 3.25, '2024-02-11', 'Refined wireframe elements and added mobile viewport layouts.'),
(2, 2, 6.00, '2024-02-12', 'Tailwind successfully integrated. Configured custom color palette.'),
(3, 1, 8.00, '2024-02-09', 'Drafted initial schemas and set up basic PostgreSQL constraints.'),
(4, 5, 40.00, '1999-03-15', 'Completed parsing of historical mainframe structures.'),
(4, 6, 25.50, '1999-03-16', 'Peer reviewed the extracted COBOL file listings.'),
(5, 6, 80.00, '1999-07-20', 'Finished rewriting comparison logical operations in modules A-M.');

INSERT INTO system_event_logs (event_type, severity_level, message, triggered_by_user_id) VALUES
('USER_REGISTRATION', 'INFO', 'User jsmith has registered successfully under tenant Acme Corporation.', 1),
('USER_REGISTRATION', 'INFO', 'User ajones has registered successfully under tenant Acme Corporation.', 2),
('BOARD_CREATION', 'INFO', 'Project Board Acme Website Redesign was created.', 1),
('CRITICAL_ALERT', 'ERROR', 'Data extraction error during replication check.', 4),
('SECURITY_AUDIT', 'WARNING', 'Failed login attempt detected from IP address on user mbolton.', 6);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_audit_user;

GRANT SELECT ON tenant_companies TO migration_reporting_user;
GRANT SELECT ON user_accounts TO migration_reporting_user;
GRANT SELECT ON project_boards TO migration_reporting_user;
GRANT SELECT ON board_columns TO migration_reporting_user;
GRANT SELECT ON task_items TO migration_reporting_user;
GRANT SELECT ON task_assignments TO migration_reporting_user;
GRANT SELECT ON work_logs TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON tenant_companies TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_boards TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON board_columns TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON work_logs TO migration_app_user;
GRANT SELECT, INSERT ON system_event_logs TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE tenant_companies_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE user_accounts_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE project_boards_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE board_columns_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE task_items_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE work_logs_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE system_event_logs_id_seq TO migration_app_user;

GRANT SELECT, INSERT ON system_event_logs TO migration_audit_user;
GRANT SELECT ON user_accounts TO migration_audit_user;
GRANT SELECT ON tenant_companies TO migration_audit_user;
GRANT USAGE, SELECT ON SEQUENCE system_event_logs_id_seq TO migration_audit_user;

SELECT 
    b.board_name,
    COALESCE(SUM(t.estimated_hours), 0.00) AS total_estimated_hours,
    COALESCE(SUM(w.hours_spent), 0.00) AS total_logged_hours,
    (COALESCE(SUM(t.estimated_hours), 0.00) - COALESCE(SUM(w.hours_spent), 0.00)) AS variance,
    CASE 
        WHEN COALESCE(SUM(t.estimated_hours), 0) = 0 THEN 0.00
        ELSE ROUND((COALESCE(SUM(w.hours_spent), 0.00) / COALESCE(SUM(t.estimated_hours), 1.00)) * 100, 2)
    END AS consumption_ratio
FROM project_boards b
LEFT JOIN board_columns c ON b.id = c.board_id
LEFT JOIN task_items t ON c.id = t.column_id
LEFT JOIN work_logs w ON t.id = w.task_id
GROUP BY b.id, b.board_name
ORDER BY consumption_ratio DESC;