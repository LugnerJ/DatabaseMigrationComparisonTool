DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    is_public BOOLEAN DEFAULT TRUE,
    priority_score INTEGER DEFAULT 0,
    tags TEXT[],
    meta_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    category VARCHAR(100),
    complexity_level INTEGER,
    feedback_notes TEXT
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
INSERT INTO users (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'Superuser profile');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Core Migration', 'Initial schema deployment', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Initial Setup', 'Database setup', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'User Auth', 'Implementation', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Query Optimization', 'Indexing', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Reporting', 'Module A', 1, 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Analytics', 'Integration', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'API Layer', 'REST', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Logging', 'Service', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Caching', 'Redis', 1, 12);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Testing', 'Unit', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Deployment', 'CI/CD', 1, 8);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Documentation', 'Technical', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Backup', 'Automation', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Monitoring', 'Prometheus', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Security', 'Encryption', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Maintenance', 'Routine', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'UI Components', 'Vue', 1, 50);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'State Management', 'Pinia', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Form Validation', 'Zod', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'File Uploads', 'S3', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Email Service', 'SMTP', 1, 8);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Notification', 'Push', 1, 12);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Search Engine', 'Elastic', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Internationalization', 'i18n', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Accessibility', 'A11y', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Refactoring', 'Legacy', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Performance', 'Bench', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Webhooks', 'Listeners', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'OAuth2', 'Provider', 1, 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Database Sharding', 'Design', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Microservices', 'Gateway', 1, 50);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Message Queue', 'RabbitMQ', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'WebSocket', 'Realtime', 1, 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'GraphQL', 'Schema', 1, 35);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 'ETL', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Logging', 'Logstash', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Audit Trails', 'Security', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Environment', 'Docker', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'K8s', 'Deployment', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Secrets', 'Vault', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'CDN', 'Cloudflare', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Load Balancer', 'Nginx', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Static Assets', 'Build', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Data Warehouse', 'Redshift', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Reporting', 'BI', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Data Cleansing', 'Validation', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Machine Learning', 'Train', 1, 60);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'ML Ops', 'Deployment', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Model Versioning', 'DVC', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Batch Jobs', 'Cron', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Rate Limiting', 'Service', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Circuit Breaker', 'Pattern', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Service Discovery', 'Consul', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Distributed Tracing', 'Jaeger', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Metrics', 'Grafana', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Alerts', 'PagerDuty', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Health Checks', 'Endpoints', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Configuration', 'Central', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Feature Flags', 'Launch', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'User Feedback', 'System', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Support Ticket', 'System', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Knowledge Base', 'Wiki', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Community', 'Forum', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Public API', 'Docs', 1, 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Legal', 'Compliance', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'GDPR', 'Compliance', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Payment Gateway', 'Stripe', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Subscription', 'Model', 1, 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Invoice', 'Automation', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Tax Calculation', 'Logic', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Refunds', 'System', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Referral', 'Program', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Affiliate', 'System', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Promo Code', 'System', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Email Blast', 'Service', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'SEO', 'Optimization', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Analytics Tracking', 'Segment', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Conversion', 'Tracking', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'A/B Testing', 'Tooling', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'User Segments', 'Logic', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Content Delivery', 'CMS', 1, 30);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Headless', 'Implementation', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'WYSIWYG', 'Editor', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Rich Media', 'Handling', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Image Optimization', 'Pipeline', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Video Hosting', 'Vimeo', 1, 20);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Live Stream', 'Infrastructure', 1, 50);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Chat System', 'Backend', 1, 40);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Push Notifications', 'Firebase', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'In-App Message', 'System', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Dark Mode', 'Design', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Responsive', 'Layout', 1, 15);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Browser Support', 'Legacy', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Offline Mode', 'ServiceWorker', 1, 25);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'PWA', 'Manifest', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Print Styles', 'CSS', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'User Profile', 'Edit', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Preferences', 'Settings', 1, 5);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Notification Prefs', 'System', 1, 10);
INSERT INTO project_tasks (project_id, title, description, assigned_to, estimated_hours) VALUES (1, 'Privacy', 'Settings', 1, 5);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
UPDATE users SET profile_data = 'Active User' WHERE user_id = 1;
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_id = 1;