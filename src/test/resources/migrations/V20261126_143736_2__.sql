DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(2048),
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority_score INTEGER DEFAULT 0,
    category_tag VARCHAR(100),
    metadata_info TEXT,
    archive_status BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1,
    can_invite BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    notification_preference VARCHAR(20) DEFAULT 'email',
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    tags TEXT[],
    task_priority VARCHAR(20),
    version_number INTEGER DEFAULT 1,
    created_by INTEGER REFERENCES users(user_id),
    completed_at TIMESTAMP WITH TIME ZONE,
    complexity_rating INTEGER DEFAULT 1
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (title, status, budget, category_tag) VALUES ('Alpha Project', 'active', 50000.00, 'Development');
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Task 1', 'Initial Setup', 1, 1);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO users (username, email, bio) VALUES ('guest_user', 'guest@example.com', 'Guest User');
INSERT INTO projects (title, status, budget, category_tag) VALUES ('Beta Project', 'pending', 12000.00, 'Marketing');
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Market Research', 'Competitor Analysis', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Planning', 'Drafting strategy', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Budgeting', 'Allocating funds', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Design', 'Logo creation', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Testing', 'A/B testing', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Launch', 'Go live', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Review', 'Performance analysis', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Reporting', 'Generate PDF', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Cleanup', 'Remove staging', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Archiving', 'Backup data', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Meeting', 'Sync call', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Documentation', 'Wiki update', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Support', 'Customer query', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Maintenance', 'Server patch', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Audit', 'Security check', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Refactoring', 'Code cleanup', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Translation', 'Locales', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Optimization', 'Speed boost', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Deployment', 'Prod push', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Feedback', 'User survey', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Onboarding', 'Add staff', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Training', 'Seminar', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Planning V2', 'Second phase', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Security V2', 'Fix bug', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Scaling', 'Add cluster', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Monitoring', 'Setup tools', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Alerting', 'Slack hooks', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Logging', 'ELK stack', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Caching', 'Redis setup', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Database', 'Migration', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Queueing', 'RabbitMQ', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('LoadBal', 'NGINX config', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('CDN', 'Cloudfront', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('SEO', 'Meta tags', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Analytics', 'Google track', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('CSS', 'Tailwind', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('JS', 'React libs', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('API', 'REST docs', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Testing Unit', 'Jest', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Testing E2E', 'Cypress', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('CI', 'GitHub Actions', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('CD', 'AWS CodeDeploy', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Docker', 'Dockerfile', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Kubernetes', 'Manifests', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Terraform', 'Infrastructure', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('VPC', 'Subnets', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('IAM', 'Roles', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Secrets', 'Vault', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Compliance', 'GDPR', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('HealthCheck', 'Endpoint', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Metrics', 'Prometheus', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Dashboards', 'Grafana', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Debug', 'Sentry', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Profiling', 'Flamegraph', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('CacheClear', 'Redis flush', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Hotfix', 'Live patch', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Rollback', 'Deploy old', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('ScalingOut', 'Autoscaling', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('ScalingIn', 'Shutdown', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Backup', 'S3 dump', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Restore', 'Recovery test', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Access', 'VPN', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Identity', 'SSO', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Provision', 'Ansible', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Image', 'Optimize PNG', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Minify', 'JS Bundle', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Bundle', 'Webpack', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Transpile', 'Babel', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Lint', 'ESLint', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Format', 'Prettier', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('DocGen', 'JSDoc', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Assets', 'Upload', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Mail', 'Sendgrid', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('SMS', 'Twilio', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Push', 'Firebase', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Socket', 'Websocket', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Auth', 'JWT', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Session', 'Cookie', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Payment', 'Stripe', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Invoices', 'Tax calc', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Subscriptions', 'Billing', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Refunds', 'Reversal', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('RefundCheck', 'Manual', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Fraud', 'Detection', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Reporting', 'CSV Export', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Export', 'XLSX', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Import', 'CSV Parse', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Sync', 'API Batch', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Clean', 'Orphaned', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Validation', 'Schema', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Normalization', 'Database', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('Aggregation', 'Report', 2, 2);
INSERT INTO project_tasks (title, task_description, project_id, assigned_to) VALUES ('End', 'Migration' , 2, 2)