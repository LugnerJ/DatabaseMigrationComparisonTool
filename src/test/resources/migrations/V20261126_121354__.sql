DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_level INT DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority INT DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    status VARCHAR(50) DEFAULT 'TODO'
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha Project', 50000.00);
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Beta Project', 75000.00);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Setup Database', 10.5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Configure Server', 5.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 1, 'Draft Architecture', 20.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 2, 'Write Specs', 15.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'UI Design', 40.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'API Development', 60.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 1, 'Unit Testing', 25.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 2, 'QA Phase', 30.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Documentation', 10.0);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Deployment', 5.0);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_by INT REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN sequence_number INT;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN impact_score NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN attachments_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN created_by INT REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN note TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INT REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_tasks ADD COLUMN epics_id INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN version_release VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN feedback_score INT;
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dev_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ux_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN pm_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_log_ref TEXT;
ALTER TABLE project_tasks ADD COLUMN custom_meta_data TEXT;
ALTER TABLE project_tasks ADD COLUMN migration_ref_id UUID;
ALTER TABLE project_tasks ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN template_id INT;
ALTER TABLE project_tasks ADD COLUMN owner_id INT REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN start_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN finish_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN actual_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN vendor_id INT;
ALTER TABLE project_tasks ADD COLUMN contract_id INT;
ALTER TABLE project_tasks ADD COLUMN license_key VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN data_center_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN server_id INT;
ALTER TABLE project_tasks ADD COLUMN database_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN schema_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INT;
ALTER TABLE project_tasks ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN failover_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN load_balancer_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dns_entry VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN port_number INT;
ALTER TABLE project_tasks ADD COLUMN protocol VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN access_control_list TEXT;
ALTER TABLE project_tasks ADD COLUMN firewall_rule_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN security_group_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN vpc_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN subnet_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN route_table_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN igw_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN nat_gateway_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peering_connection_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN vpn_connection_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN direct_connect_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN endpoint_service_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN private_link_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN transit_gateway_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN client_vpn_id VARCHAR(100)