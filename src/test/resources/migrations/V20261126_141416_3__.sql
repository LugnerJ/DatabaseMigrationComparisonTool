DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP,
    password_hash VARCHAR(512),
    role_name VARCHAR(50),
    department_code VARCHAR(10),
    preferred_language VARCHAR(5) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    session_timeout INTEGER DEFAULT 3600
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_auth(user_id),
    priority_level INTEGER,
    is_internal BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(255),
    region VARCHAR(50),
    contract_type VARCHAR(50),
    version_number INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100),
    key_value TEXT,
    created_by VARCHAR(100),
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_assigned VARCHAR(100),
    join_date DATE,
    allocation_percentage INTEGER,
    access_level VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    completion_status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    is_milestone BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assignment_type VARCHAR(50),
    is_primary BOOLEAN DEFAULT TRUE,
    approved_by INTEGER REFERENCES users_auth(user_id),
    approval_date TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON TABLE users_auth TO dev_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metadata TO dev_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO dev_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO dev_user_01;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_user_02;
INSERT INTO users_auth (username, email, role_name) VALUES ('admin_user', 'admin@company.com', 'ADMIN');
INSERT INTO projects (project_name, project_code, budget, status) VALUES ('Migration Project', 'MIG-2024', 50000.00, 'ACTIVE');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'DeploymentEnv', 'Production');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'OwnerDepartment', 'IT');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'LogLevel', 'DEBUG');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'RetryPolicy', 'Exponential');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'CacheStrategy', 'LRU');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'ConcurrencyLimit', '100');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'SSLRequired', 'TRUE');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'AuditLogging', 'ENABLED');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'SchemaVersion', '2.0.1');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'DataRetentionDays', '365');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'PrimaryDataCenter', 'US-EAST');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'SecondaryDataCenter', 'US-WEST');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'MonitoringService', 'Datadog');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'AlertChannel', 'Slack');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'NotificationLevel', 'WARN');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'MaxConnections', '500');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'TimeoutSeconds', '30');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'CompressionEnabled', 'TRUE');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'EncryptionMethod', 'AES256');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'BackupFrequency', 'DAILY');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'MaintenanceWindow', 'Sunday 02:00');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'LoadBalancer', 'NGINX');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'ApiGateway', 'Kong');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'AuthType', 'OAuth2');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'TokenExpiry', '3600');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'CorsEnabled', 'TRUE');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'AllowedOrigins', '*');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'MaxRetries', '5');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'ServiceMesh', 'Istio');
INSERT INTO project_metadata (project_id, key_name, key_value) VALUES (1, 'MessageQueue', 'RabbitMQ')