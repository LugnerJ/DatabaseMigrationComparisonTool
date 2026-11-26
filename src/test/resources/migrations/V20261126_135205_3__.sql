DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users (username, email, department_id, bio) VALUES ('alice_mgr', 'alice@company.com', 1, 'Senior Project Manager');
INSERT INTO users (username, email, department_id, bio) VALUES ('bob_dev', 'bob@company.com', 1, 'Fullstack Developer');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-10-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, title, assigned_to, priority, completed) VALUES (1, 'Setup Database Schema', 2, 1, FALSE);
INSERT INTO project_tasks (project_id, title, assigned_to, priority, completed) VALUES (1, 'Test Migration Scripts', 2, 2, FALSE);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE users SET bio = 'Chief Architect' WHERE username = 'alice_mgr';
UPDATE projects SET status = 'Completed' WHERE name = 'Legacy Migration';

INSERT INTO project_members (project_id, user_id, role, assigned_at) SELECT p.project_id, u.user_id, 'Lead', CURRENT_DATE FROM projects p, users u WHERE u.username = 'alice_mgr' AND p.name = 'Database Migration';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value TEXT
);

INSERT INTO system_settings (setting_key, setting_value) VALUES ('max_connections', '100');
INSERT INTO system_settings (setting_key, setting_value) VALUES ('log_level', 'info');

INSERT INTO audit_logs (table_name, action_type, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, user_name) VALUES ('users', 'UPDATE', 'admin');

CREATE TABLE feature_flags (
    flag_id SERIAL PRIMARY KEY,
    flag_name VARCHAR(100),
    is_enabled BOOLEAN
);

INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('enable_new_dashboard', TRUE);
INSERT INTO feature_flags (flag_name, is_enabled) VALUES ('beta_api', FALSE);

CREATE TABLE supplier_contacts (
    contact_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255)
);

INSERT INTO supplier_contacts (name, email) VALUES ('Cloud Provider', 'support@cloud.com');

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    stock_count INTEGER
);

INSERT INTO inventory_items (item_name, stock_count) VALUES ('Server Rack', 10);
INSERT INTO inventory_items (item_name, stock_count) VALUES ('Workstation', 50);

ALTER TABLE inventory_items ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE supplier_contacts ADD COLUMN phone VARCHAR(20);

CREATE TABLE backup_schedules (
    schedule_id SERIAL PRIMARY KEY,
    backup_name VARCHAR(100),
    cron_expression VARCHAR(100)
);

INSERT INTO backup_schedules (backup_name, cron_expression) VALUES ('Daily DB Dump', '0 0 * * *');

CREATE TABLE error_reports (
    report_id SERIAL PRIMARY KEY,
    error_message TEXT,
    severity INTEGER
);

INSERT INTO error_reports (error_message, severity) VALUES ('Connection timeout', 1);

CREATE TABLE app_versions (
    version_id SERIAL PRIMARY KEY,
    version_string VARCHAR(20),
    release_date DATE
);

INSERT INTO app_versions (version_string, release_date) VALUES ('1.0.0', '2023-01-01');

CREATE TABLE access_logs (
    access_id SERIAL PRIMARY KEY,
    ip_address VARCHAR(50),
    access_time TIMESTAMP
);

INSERT INTO access_logs (ip_address, access_time) VALUES ('192.168.1.1', CURRENT_TIMESTAMP);

CREATE TABLE notification_queue (
    notification_id SERIAL PRIMARY KEY,
    content TEXT,
    is_sent BOOLEAN
);

INSERT INTO notification_queue (content, is_sent) VALUES ('System update', FALSE);

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    subject VARCHAR(255),
    status VARCHAR(50)
);

INSERT INTO support_tickets (subject, status) VALUES ('Cannot access portal', 'Open');

CREATE TABLE client_feedback (
    feedback_id SERIAL PRIMARY KEY,
    comment TEXT,
    rating INTEGER
);

INSERT INTO client_feedback (comment, rating) VALUES ('Great service', 5);

CREATE TABLE subscription_plans (
    plan_id SERIAL PRIMARY KEY,
    plan_name VARCHAR(100),
    price NUMERIC(10, 2)
);

INSERT INTO subscription_plans (plan_name, price) VALUES ('Basic', 9.99);
INSERT INTO subscription_plans (plan_name, price) VALUES ('Pro', 19.99);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    avatar_url VARCHAR(255)
);

INSERT INTO user_profiles (user_id, avatar_url) VALUES (1, 'https://example.com/alice.jpg');

CREATE TABLE tags (
    tag_id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50)
);

INSERT INTO tags (tag_name) VALUES ('urgent'), ('bug'), ('feature');

CREATE TABLE task_tags (
    task_id INTEGER REFERENCES project_tasks(task_id),
    tag_id INTEGER REFERENCES tags(tag_id)
);

INSERT INTO task_tags (task_id, tag_id) VALUES (1, 2);

CREATE TABLE system_notes (
    note_id SERIAL PRIMARY KEY,
    content TEXT
);

INSERT INTO system_notes (content) VALUES ('Initial migration completed');

CREATE TABLE session_data (
    session_id VARCHAR(255) PRIMARY KEY,
    data_content TEXT
);

INSERT INTO session_data (session_id, data_content) VALUES ('abc12345', '{"user_id": 1}');

CREATE TABLE contact_requests (
    request_id SERIAL PRIMARY KEY,
    email VARCHAR(255),
    message TEXT
);

INSERT INTO contact_requests (email, message) VALUES ('user@test.com', 'Please help');

CREATE TABLE maintenance_tasks (
    maint_id SERIAL PRIMARY KEY,
    description TEXT
);

INSERT INTO maintenance_tasks (description) VALUES ('Clean up old logs');

CREATE TABLE research_papers (
    paper_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    abstract TEXT
);

INSERT INTO research_papers (title, abstract) VALUES ('SQL Optimizations', 'Analysis of queries');

CREATE TABLE archive_tables (
    archive_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100)
);

INSERT INTO archive_tables (table_name) VALUES ('old_users');

CREATE TABLE external_links (
    link_id SERIAL PRIMARY KEY,
    url VARCHAR(255)
);

INSERT INTO external_links (url) VALUES ('https://www.postgresql.org');

CREATE TABLE dev_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100)
);

INSERT INTO dev_teams (team_name) VALUES ('Core Engine');

CREATE TABLE team_members (
    team_id INTEGER REFERENCES dev_teams(team_id),
    user_id INTEGER REFERENCES users(user_id)
);

INSERT INTO team_members (team_id, user_id) VALUES (1, 2);

CREATE TABLE document_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO document_categories (name) VALUES ('Technical');

CREATE TABLE documents (
    doc_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    category_id INTEGER REFERENCES document_categories(category_id)
);

INSERT INTO documents (title, category_id) VALUES ('System Design', 1);

CREATE TABLE license_keys (
    key_id SERIAL PRIMARY KEY,
    license_key VARCHAR(255)
);

INSERT INTO license_keys (license_key) VALUES ('XYZ-123-ABC');

CREATE TABLE data_exports (
    export_id SERIAL PRIMARY KEY,
    format VARCHAR(10)
);

INSERT INTO data_exports (format) VALUES ('csv');

CREATE TABLE analytics_data (
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100)
);

INSERT INTO analytics_data (event_name) VALUES ('page_view');

CREATE TABLE password_resets (
    request_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id)
);

INSERT INTO password_resets (user_id) VALUES (1);

CREATE TABLE deployment_history (
    deploy_id SERIAL PRIMARY KEY,
    version VARCHAR(20)
);

INSERT INTO deployment_history (version) VALUES ('1.1.0');

CREATE TABLE server_nodes (
    node_id SERIAL PRIMARY KEY,
    node_name VARCHAR(100)
);

INSERT INTO server_nodes (node_name) VALUES ('Node-01');

CREATE TABLE node_health (
    health_id SERIAL PRIMARY KEY,
    status VARCHAR(50)
);

INSERT INTO node_health (status) VALUES ('Healthy');

CREATE TABLE api_keys (
    api_id SERIAL PRIMARY KEY,
    key_value VARCHAR(255)
);

INSERT INTO api_keys (key_value) VALUES ('secret_key_123');

CREATE TABLE service_catalog (
    service_id SERIAL PRIMARY KEY,
    service_name VARCHAR(100)
);

INSERT INTO service_catalog (service_name) VALUES ('Auth Service');

CREATE TABLE billing_history (
    bill_id SERIAL PRIMARY KEY,
    amount NUMERIC(10, 2)
);

INSERT INTO billing_history (amount) VALUES (49.99);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100)
);

INSERT INTO user_roles (role_name) VALUES ('Admin');

CREATE TABLE audit_trail_archive (
    archive_id SERIAL PRIMARY KEY,
    original_id INTEGER
);

INSERT INTO audit_trail_archive (original_id) VALUES (1);

CREATE TABLE storage_buckets (
    bucket_id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO storage_buckets (name) VALUES ('backups-s3');

CREATE TABLE file_metadata (
    file_id SERIAL PRIMARY KEY,
    filename VARCHAR(255)
);

INSERT INTO file_metadata (filename) VALUES ('data.json');

CREATE TABLE cron_jobs (
    job_id SERIAL PRIMARY KEY,
    command TEXT
);

INSERT INTO cron_jobs (command) VALUES ('vacuumdb');

CREATE TABLE cluster_config (
    config_id SERIAL PRIMARY KEY,
    param_name VARCHAR(100)
);

INSERT INTO cluster_config (param_name) VALUES ('max_parallel_workers');

CREATE TABLE workload_stats (
    stat_id SERIAL PRIMARY KEY,
    query_count INTEGER
);

INSERT INTO workload_stats (query_count) VALUES (500);

CREATE TABLE cloud_instances (
    instance_id SERIAL PRIMARY KEY,
    region VARCHAR(50)
);

INSERT INTO cloud_instances (region) VALUES ('us-east-1');

CREATE TABLE firewall_rules (
    rule_id SERIAL PRIMARY KEY,
    port INTEGER
);

INSERT INTO firewall_rules (port) VALUES (5432);

CREATE TABLE cache_nodes (
    cache_id SERIAL PRIMARY KEY,
    host VARCHAR(100)
);

INSERT INTO cache_nodes (host) VALUES ('127.0.0.1');

CREATE TABLE message_bus (
    msg_id SERIAL PRIMARY KEY,
    topic VARCHAR(100)
);

INSERT INTO message_bus (topic) VALUES ('orders');

CREATE TABLE worker_threads (
    thread_id SERIAL PRIMARY KEY,
    status VARCHAR(50)
);

INSERT INTO worker_threads (status) VALUES ('Idle');

CREATE TABLE load_balancers (
    lb_id SERIAL PRIMARY KEY,
    dns_name VARCHAR(255)
);

INSERT INTO load_balancers (dns_name) VALUES ('lb.company.com');

CREATE TABLE proxy_settings (
    proxy_id SERIAL PRIMARY KEY,
    url VARCHAR(255)
);

INSERT INTO proxy_settings (url) VALUES ('http://proxy.internal');

CREATE TABLE registry_images (
    image_id SERIAL PRIMARY KEY,
    tag VARCHAR(50)
);

INSERT INTO registry_images (tag) VALUES ('latest');

CREATE TABLE security_audits (
    audit_id SERIAL PRIMARY KEY,
    finding TEXT
);

INSERT INTO security_audits (finding) VALUES ('none');

CREATE TABLE compliance_checks (
    check_id SERIAL PRIMARY KEY,
    passed BOOLEAN
);

INSERT INTO compliance_checks (passed) VALUES (TRUE);

CREATE TABLE user_consents (
    consent_id SERIAL PRIMARY KEY,
    accepted BOOLEAN
);

INSERT INTO user_consents (accepted) VALUES (TRUE);

CREATE TABLE app_events (
    event_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100)
);

INSERT INTO app_events (event_type) VALUES ('login');

CREATE TABLE resource_usage (
    usage_id SERIAL PRIMARY KEY,
    cpu_load NUMERIC(5, 2)
);

INSERT INTO resource_usage (cpu_load) VALUES (12.5);

CREATE TABLE system_alerts (
    alert_id SERIAL PRIMARY KEY,
    message TEXT
);

INSERT INTO system_alerts (message) VALUES ('Disk usage high');

CREATE TABLE incident_reports (
    incident_id SERIAL PRIMARY KEY,
    summary TEXT
);

INSERT INTO incident_reports (summary) VALUES ('Latency issue');

CREATE TABLE dependency_map (
    dep_id SERIAL PRIMARY KEY,
    service_a VARCHAR(100),
    service_b VARCHAR(100)
);

INSERT INTO dependency_map (service_a, service_b) VALUES ('Web', 'API');

CREATE TABLE training_materials (
    material_id SERIAL PRIMARY KEY,
    title VARCHAR(255)
);

INSERT INTO training_materials (title) VALUES ('Postgres Basics');

CREATE TABLE certification_records (
    cert_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id)
);

INSERT INTO certification_records (user_id) VALUES (1);

CREATE TABLE software_licenses (
    license_id SERIAL PRIMARY KEY,
    software_name VARCHAR(100)
);

INSERT INTO software_licenses (software_name) VALUES ('IDE');

CREATE TABLE internal_wiki (
    page_id SERIAL PRIMARY KEY,
    content TEXT
);

INSERT INTO internal_wiki (content) VALUES ('Project Wiki Start');

CREATE TABLE meeting_notes (
    meeting_id SERIAL PRIMARY KEY,
    topic VARCHAR(255)
);

INSERT INTO meeting_notes (topic) VALUES ('Sync');

CREATE TABLE team_projects (
    link_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES dev_teams(team_id),
    project_id INTEGER REFERENCES projects(project_id)
);

INSERT INTO team_projects (team_id, project_id) VALUES (1, 1);

CREATE TABLE feedback_loop (
    loop_id SERIAL PRIMARY KEY,
    step_name VARCHAR(100)
);

INSERT INTO feedback_loop (step_name) VALUES ('Review');

CREATE TABLE release_notes (
    note_id SERIAL PRIMARY KEY,
    body TEXT
);

INSERT INTO release_notes (body) VALUES ('Fixed bugs');

CREATE TABLE status_codes (
    code_id SERIAL PRIMARY KEY,
    description VARCHAR(255)
);

INSERT INTO status_codes (description) VALUES ('Success');

CREATE TABLE connection_pools (
    pool_id SERIAL PRIMARY KEY,
    max_size INTEGER
);

INSERT INTO connection_pools (max_size) VALUES (20);

CREATE TABLE log_rotations (
    rotation_id SERIAL PRIMARY KEY,
    period VARCHAR(20)
);

INSERT INTO log_rotations (period) VALUES ('monthly');

CREATE TABLE cluster_nodes (
    node_id SERIAL PRIMARY KEY,
    is_master BOOLEAN
);

INSERT INTO cluster_nodes (is_master) VALUES (TRUE);

CREATE TABLE backup_logs (
    log_id SERIAL PRIMARY KEY,
    status VARCHAR(20)
);

INSERT INTO backup_logs (status) VALUES ('ok');

CREATE TABLE session_tokens (
    token_id SERIAL PRIMARY KEY,
    token_hash VARCHAR(255)
);

INSERT INTO session_tokens (token_hash) VALUES ('hash123');

CREATE TABLE rate_limits (
    limit_id SERIAL PRIMARY KEY,
    requests_per_min INTEGER
);

INSERT INTO rate_limits (requests_per_min) VALUES (1000);

CREATE TABLE event_subscribers (
    sub_id SERIAL PRIMARY KEY,
    email VARCHAR(255)
);

INSERT INTO event_subscribers (email) VALUES ('dev@example.com');

CREATE TABLE metric_data (
    metric_id SERIAL PRIMARY KEY,
    value NUMERIC(10, 4)
);

INSERT INTO metric_data (value) VALUES (0.9999);

CREATE TABLE platform_config (
    config_id SERIAL PRIMARY KEY,
    key VARCHAR(100)
);

INSERT INTO platform_config (key) VALUES ('env');

CREATE TABLE cleanup_tasks (
    task_id SERIAL PRIMARY KEY,
    table_ref VARCHAR(100)
);

INSERT INTO cleanup_tasks (table_ref) VALUES ('access_logs');

CREATE TABLE performance_benchmarks (
    bench_id SERIAL PRIMARY KEY,
    score INTEGER
);

INSERT INTO performance_benchmarks (score) VALUES (95);

CREATE TABLE dev_environments (
    env_id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO dev_environments (name) VALUES ('staging');

CREATE TABLE deployment_targets (
    target_id SERIAL PRIMARY KEY,
    ip_addr VARCHAR(50)
);

INSERT INTO deployment_targets (ip_addr) VALUES ('10.0.0.5');

CREATE TABLE task_priorities (
    priority_id SERIAL PRIMARY KEY,
    level_name VARCHAR(20)
);

INSERT INTO task_priorities (level_name) VALUES ('High');

CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO project_phases (name) VALUES ('Planning');

CREATE TABLE audit_keys (
    key_id SERIAL PRIMARY KEY,
    secret VARCHAR(255)
);

INSERT INTO audit_keys (secret) VALUES ('abc');

CREATE TABLE user_preferences (
    pref_id SERIAL PRIMARY KEY,
    theme VARCHAR(20)
);

INSERT INTO user_preferences (theme) VALUES ('dark');

CREATE TABLE support_priority (
    priority_id SERIAL PRIMARY KEY,
    name VARCHAR(20)
);

INSERT INTO support_priority (name) VALUES ('Urgent');

CREATE TABLE team_goals (
    goal_id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO team_goals (name) VALUES ('Increase Velocity');

CREATE TABLE task_status (
    status_id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO task_status (name) VALUES ('Backlog');

CREATE TABLE build_logs (
    build_id SERIAL PRIMARY KEY,
    result VARCHAR(20)
);

INSERT INTO build_logs (result) VALUES ('passed');

CREATE TABLE container_registry (
    registry_id SERIAL PRIMARY KEY,
    url VARCHAR(255)
);

INSERT INTO container_registry (url) VALUES ('docker.io');

CREATE TABLE platform_admins (
    admin_id SERIAL PRIMARY KEY,
    username VARCHAR(50)
);

INSERT INTO platform_admins (username) VALUES ('root');

CREATE TABLE app_metrics (
    metric_id SERIAL PRIMARY KEY,
    latency INTEGER
);

INSERT INTO app_metrics (latency) VALUES (10);

CREATE TABLE backup_targets (
    target_id SERIAL PRIMARY KEY,
    path VARCHAR(255)
);

INSERT INTO backup_targets (path) VALUES ('/mnt/backups');

CREATE TABLE session_configs (
    config_id SERIAL PRIMARY KEY,
    timeout INTEGER
);

INSERT INTO session_configs (timeout) VALUES (3600);

CREATE TABLE global_variables (
    var_name VARCHAR(50) PRIMARY KEY,
    var_value VARCHAR(255)
);

INSERT INTO global_variables (var_name, var_value) VALUES ('version', '1.0');

COMMIT;