DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS app_users;

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    is_staff BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    billing_plan VARCHAR(50) DEFAULT 'free' NOT NULL,
    is_suspended BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    owner_id BIGINT NOT NULL,
    CONSTRAINT fk_organization_owner FOREIGN KEY (owner_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'planning' NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_project_organization FOREIGN KEY (organization_id) REFERENCES organizations(organization_id),
    CONSTRAINT uq_project_organization_name UNIQUE (organization_id, name)
);

CREATE TABLE project_members (
    project_member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    role VARCHAR(50) DEFAULT 'member' NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_member_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_member_user FOREIGN KEY (user_id) REFERENCES app_users(user_id),
    CONSTRAINT uq_project_member UNIQUE (project_id, user_id)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo' NOT NULL,
    priority VARCHAR(20) DEFAULT 'medium' NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2),
    creator_id BIGINT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_creator FOREIGN KEY (creator_id) REFERENCES app_users(user_id)
);

CREATE TABLE task_assignments (
    task_assignment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    assigned_by_id BIGINT,
    CONSTRAINT fk_assignment_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_assignment_user FOREIGN KEY (user_id) REFERENCES app_users(user_id),
    CONSTRAINT fk_assignment_assigner FOREIGN KEY (assigned_by_id) REFERENCES app_users(user_id),
    CONSTRAINT uq_task_assignment UNIQUE (task_id, user_id)
);

CREATE TABLE task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_id BIGINT NOT NULL,
    content TEXT NOT NULL,
    is_edited BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_comment_task FOREIGN KEY (task_id) REFERENCES tasks(task_id),
    CONSTRAINT fk_comment_author FOREIGN KEY (author_id) REFERENCES app_users(user_id)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

INSERT INTO app_users (username, email, password_hash, first_name, last_name, is_active, is_staff)
VALUES
('alice_dev', 'alice@example.com', '$2b$12$K3fG8j9H2kLmNoPqRsTuUvWxYz1234567890abcdefghijkl', 'Alice', 'Smith', TRUE, FALSE),
('bob_manager', 'bob@example.com', '$2b$12$K3fG8j9H2kLmNoPqRsTuUvWxYz0987654321fedcbaizywx', 'Bob', 'Johnson', TRUE, TRUE),
('charlie_qa', 'charlie@example.com', '$2b$12$L4gH9j0I3kMnOpQrStUvWxXyZa1234567890bcdefghijk', 'Charlie', 'Brown', TRUE, FALSE),
('diana_admin', 'diana@example.com', '$2b$12$M5hI0k1J4lNoPqRsTuVwXyYzAb1234567890cdefghijkl', 'Diana', 'Prince', TRUE, TRUE);

INSERT INTO organizations (name, slug, description, billing_plan, owner_id)
SELECT
    'Acme Corporation' AS name,
    'acme-corp' AS slug,
    'Enterprise-grade widgets and solutions' AS description,
    'premium' AS billing_plan,
    user_id FROM app_users WHERE username = 'bob_manager';

INSERT INTO organizations (name, slug, description, billing_plan, owner_id)
SELECT
    'Initech Software' AS name,
    'initech' AS slug,
    'We specialize in TPS reports' AS description,
    'free' AS billing_plan,
    user_id FROM app_users WHERE username = 'alice_dev';

INSERT INTO projects (organization_id, name, description, status, start_date, end_date, budget)
SELECT
    organization_id,
    'Project Phoenix' AS name,
    'Rebuilding the legacy core system with modern microservices architecture' AS description,
    'active' AS status,
    CURRENT_DATE AS start_date,
    CURRENT_DATE + INTERVAL '12 months' AS end_date,
    150000.00 AS budget
FROM organizations WHERE slug = 'acme-corp';

INSERT INTO projects (organization_id, name, description, status, start_date, end_date, budget)
SELECT
    organization_id,
    'TPS Report Automator' AS name,
    'Streamlining the generation and distribution of TPS reports across departments' AS description,
    'planning' AS status,
    CURRENT_DATE + INTERVAL '1 month' AS start_date,
    CURRENT_DATE + INTERVAL '4 months' AS end_date,
    45000.00 AS budget
FROM organizations WHERE slug = 'initech';

INSERT INTO project_members (project_id, user_id, role)
SELECT p.project_id, u.user_id, 'lead'
FROM projects p, app_users u
WHERE p.name = 'Project Phoenix' AND u.username = 'bob_manager';

INSERT INTO project_members (project_id, user_id, role)
SELECT p.project_id, u.user_id, 'developer'
FROM projects p, app_users u
WHERE p.name = 'Project Phoenix' AND u.username = 'alice_dev';

INSERT INTO project_members (project_id, user_id, role)
SELECT p.project_id, u.user_id, 'tester'
FROM projects p, app_users u
WHERE p.name = 'Project Phoenix' AND u.username = 'charlie_qa';

INSERT INTO project_members (project_id, user_id, role)
SELECT p.project_id, u.user_id, 'lead'
FROM projects p, app_users u
WHERE p.name = 'TPS Report Automator' AND u.username = 'alice_dev';

INSERT INTO tasks (project_id, title, description, status, priority, due_date, estimated_hours, creator_id)
SELECT
    p.project_id,
    'Design Database Schema' AS title,
    'Create primary relational schema for migration metrics and entity storage.' AS description,
    'completed' AS status,
    'high' AS priority,
    CURRENT_TIMESTAMP + INTERVAL '3 days' AS due_date,
    24.00 AS estimated_hours,
    u.user_id AS creator_id
FROM projects p, app_users u
WHERE p.name = 'Project Phoenix' AND u.username = 'bob_manager';

INSERT INTO tasks (project_id, title, description, status, priority, due_date, estimated_hours, creator_id)
SELECT
    p.project_id,
    'Implement Authentication Module' AS title,
    'Integrate secure JWT and OAuth2 flows with role-based access controls.' AS description,
    'inprogress' AS status,
    'critical' AS priority,
    CURRENT_TIMESTAMP + INTERVAL '7 days' AS due_date,
    40.00 AS estimated_hours,
    u.user_id AS creator_id
FROM projects p, app_users u
WHERE p.name = 'Project Phoenix' AND u.username = 'alice_dev';

INSERT INTO tasks (project_id, title, description, status, priority, due_date, estimated_hours, creator_id)
SELECT
    p.project_id,
    'Write Integration Tests' AS title,
    'Build automated QA test suites covering user signups and authorization workflows.' AS description,
    'todo' AS status,
    'medium' AS priority,
    CURRENT_TIMESTAMP + INTERVAL '14 days' AS due_date,
    16.50 AS estimated_hours,
    u.user_id AS creator_id
FROM projects p, app_users u
WHERE p.name = 'Project Phoenix' AND u.username = 'charlie_qa';

INSERT INTO task_assignments (task_id, user_id, assigned_by_id)
SELECT t.task_id, u_assignee.user_id, u_creator.user_id
FROM tasks t, app_users u_assignee, app_users u_creator
WHERE t.title = 'Design Database Schema'
  AND u_assignee.username = 'alice_dev'
  AND u_creator.username = 'bob_manager';

INSERT INTO task_assignments (task_id, user_id, assigned_by_id)
SELECT t.task_id, u_assignee.user_id, u_creator.user_id
FROM tasks t, app_users u_assignee, app_users u_creator
WHERE t.title = 'Implement Authentication Module'
  AND u_assignee.username = 'alice_dev'
  AND u_creator.username = 'alice_dev';

INSERT INTO task_comments (task_id, author_id, content)
SELECT t.task_id, u.user_id, 'Draft schema approved. Please pay attention to indexes on foreign keys.'
FROM tasks t, app_users u
WHERE t.title = 'Design Database Schema' AND u.username = 'bob_manager';

INSERT INTO task_comments (task_id, author_id, content)
SELECT t.task_id, u.user_id, 'Indexes have been planned. Proceeding with migration scripts.'
FROM tasks t, app_users u
WHERE t.title = 'Design Database Schema' AND u.username = 'alice_dev';

INSERT INTO audit_logs (user_id, action, table_name, record_id, old_values, new_values, ip_address)
SELECT
    u.user_id,
    'INSERT' AS action,
    'app_users' AS table_name,
    u.user_id AS record_id,
    NULL AS old_values,
    'username=' || u.username || ';email=' || u.email AS new_values,
    '192.168.1.100' AS ip_address
FROM app_users u;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_writer;
DROP USER IF EXISTS migration_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE app_users TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE organizations TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT ALL PRIVILEGES ON SEQUENCE app_users_user_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE organizations_organization_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE project_members_project_member_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE tasks_task_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE task_assignments_task_assignment_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE task_comments_comment_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_log_id_seq TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO migration_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_writer;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE app_users_user_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE organizations_organization_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE project_members_project_member_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE tasks_task_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE task_assignments_task_assignment_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE task_comments_comment_id_seq TO migration_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO migration_writer;

GRANT SELECT ON TABLE app_users TO migration_reader;
GRANT SELECT ON TABLE organizations TO migration_reader;
GRANT SELECT ON TABLE projects TO migration_reader;
GRANT SELECT ON TABLE project_members TO migration_reader;
GRANT SELECT ON TABLE tasks TO migration_reader;
GRANT SELECT ON TABLE task_assignments TO migration_reader;
GRANT SELECT ON TABLE task_comments TO migration_reader;
GRANT SELECT ON TABLE audit_logs TO migration_reader;