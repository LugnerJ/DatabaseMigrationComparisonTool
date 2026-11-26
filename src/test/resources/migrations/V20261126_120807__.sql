DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    department VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    permissions_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users (username, email, first_name, last_name, department) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin', 'IT');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Main Project', 'First system migration project', 50000.00, 'active');
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Initial Migration', 'Set up base tables', 'in-progress', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Testing', 'Run unit tests on migration', 'pending', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Documentation', 'Write migration docs', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Security Audit', 'Review SQL scripts', 'pending', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Backup Setup', 'Configure RMAN', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Performance Tuning', 'Analyze explain plans', 'pending', 25);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Final Deployment', 'Cutover to new schema', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Monitoring Setup', 'Add alerts', 'pending', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'User Training', 'Train team', 'pending', 16);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Cleanup', 'Remove staging data', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Reporting', 'Set up BI dashboard', 'pending', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Data Validation', 'Verify counts', 'pending', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Log Rotation', 'Update cron jobs', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'API Integration', 'Expose endpoints', 'pending', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Cache Warmup', 'Clear redis keys', 'pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'SSL Renewal', 'Update certificates', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Proxy config', 'Reload Nginx', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'DB Patching', 'Upgrade minor version', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Capacity Planning', 'Forecast storage', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'User Access Review', 'Check roles', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Dependency Update', 'Refresh npm packages', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Load Balancer Config', 'Update weighted routes', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Database Indexing', 'Create missing indices', 'pending', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Firewall Rules', 'Update IP whitelist', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Version control', 'Git repo cleanup', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Email Templates', 'Update branding', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Content Sync', 'Update assets', 'pending', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Mobile Assets', 'Resizing images', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Search Config', 'Update facets', 'pending', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Locale Setup', 'Add Spanish support', 'pending', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Analytics Tagging', 'Google tag manager', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Session Timeout', 'Reduce duration', 'pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Cookie Policy', 'Update banner', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'SEO Meta tags', 'Update dynamic head', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Sitemap Gen', 'Regenerate XML', 'pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Robots file', 'Update rules', 'pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Redirects', 'Handle 301s', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Error Pages', 'Custom 404', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Breadcrumbs', 'Improve hierarchy', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Pagination', 'Fix depth issue', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Favicon', 'Update branding', 'pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Dark Mode', 'Toggle implementation', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Contrast check', 'A11y verification', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Keyboard Nav', 'Test menu links', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Aria labels', 'Add to icons', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Modal Focus', 'Trap focus', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Font scale', 'Ensure responsiveness', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Unit Tests', 'Increase coverage', 'pending', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Integration Tests', 'API flows', 'pending', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'E2E Tests', 'Cypress scenarios', 'pending', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Load Tests', 'K6 scripts', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Memory Leak check', 'Analyze profiles', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Thread count', 'Check pooling', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Connection limits', 'Audit config', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Query plan', 'Review slow logs', 'pending', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Index maintenance', 'Rebuild bloated', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Vacuum analyze', 'Run stats', 'pending', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Lock monitoring', 'Identify waiters', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Disk usage', 'Archive old logs', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Storage tiers', 'Move cold data', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Read replicas', 'Setup lag alerts', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Consistency checks', 'Run checksum', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Failover test', 'Simulate crash', 'pending', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Recovery test', 'Restore from dump', 'pending', 16);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Point in time', 'Verify PITR', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Write ahead logs', 'Archive settings', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Config sync', 'Compare prod/dev', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Env variables', 'Audit secrets', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Key rotation', 'Rotate API keys', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Auth middleware', 'Refresh tokens', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'CORS config', 'Strict origins', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Rate limiting', 'Implement throttle', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'IP blocklist', 'Update threats', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'CSRF protection', 'Enable tokens', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'XSS sanitization', 'Library config', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'SQL injection', 'Audit queries', 'pending', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Audit logs', 'Log user actions', 'pending', 9);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Alerting', 'Slack integration', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Log parsing', 'Centralize logs', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Dashboards', 'Visualize metrics', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Error tracking', 'Setup Sentry', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Health checks', 'Add /health endpoint', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Uptime monitoring', 'Ping endpoints', 'pending', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Deployment pipeline', 'GitHub actions', 'pending', 12);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Build cache', 'Optimize docker', 'pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Image signing', 'Sign containers', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Registry purge', 'Delete old tags', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'K8s deployment', 'Update manifests', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Ingress rules', 'Route mapping', 'pending', 6);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Horizontal scaling', 'HPA setup', 'pending', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Resource quotas', 'Limit memory', 'pending', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Secret management', 'Vault injection', 'pending', 7);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Final polish', 'QA signoff', 'pending', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Release note', 'Update changelog', 'pending', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, task_description, status, estimated_hours) VALUES (1, 1, 'Closing', 'Wrap up meeting', 'pending', 1)