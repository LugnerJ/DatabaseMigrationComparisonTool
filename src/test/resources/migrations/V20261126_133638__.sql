DROP TABLE IF EXISTS "project_tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "users_app";
DROP ROLE IF EXISTS "app_admin";
DROP ROLE IF EXISTS "app_readonly";

CREATE ROLE "app_admin" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "app_readonly" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "users_app" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "last_login" TIMESTAMP,
    "login_count" INTEGER DEFAULT 0
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "owner_id" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE,
    "priority" INTEGER DEFAULT 1,
    "status" VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE "project_tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "assigned_to" INTEGER,
    "due_date" TIMESTAMP,
    "completed" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE "projects" ADD CONSTRAINT "fk_owner" FOREIGN KEY ("owner_id") REFERENCES "users_app" ("id");
ALTER TABLE "project_tasks" ADD CONSTRAINT "fk_project" FOREIGN KEY ("project_id") REFERENCES "projects" ("id");

GRANT SELECT, INSERT, UPDATE, DELETE ON "users_app" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON "projects" TO "app_admin";
GRANT SELECT, INSERT, UPDATE, DELETE ON "project_tasks" TO "app_admin";

GRANT SELECT ON "users_app" TO "app_readonly";
GRANT SELECT ON "projects" TO "app_readonly";
GRANT SELECT ON "project_tasks" TO "app_readonly";

INSERT INTO "users_app" ("username", "email") VALUES ('admin_user', 'admin@example.com');
INSERT INTO "projects" ("owner_id", "name", "description", "budget") VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00);
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Setup DB', 'Initialize the database schema for the project');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Configure CI', 'Setup continuous integration pipeline');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Draft UI', 'Create initial wireframes');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Define API', 'Document REST endpoints');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Unit Testing', 'Write base test suite');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Logging', 'Setup centralized logging');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Cache Layer', 'Implement Redis cache');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Auth Module', 'Implement JWT authentication');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Validation', 'Implement request validation');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Docs', 'Write project documentation');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Deployment', 'Automate deployment process');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Monitoring', 'Setup uptime monitoring');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Backup', 'Implement automated database backups');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Security Audit', 'Conduct initial security review');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Performance Tuning', 'Optimize slow queries');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Cleanup', 'Remove temporary files');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Release', 'Mark release v1.0');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Feedback', 'Gather user feedback');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Refactor', 'Clean up technical debt');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Scaling', 'Load testing');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Email Service', 'Setup transactional email');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Storage', 'Setup S3 integration');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Localization', 'Prepare for multi-language');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Search', 'Setup Full-Text indexing');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Analytics', 'Integrate analytics dashboard');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'UI Polish', 'Final design tweaks');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Mobile Responsive', 'Adjust layouts for mobile');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Accessibility', 'Ensure WCAG compliance');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'SEO', 'Optimize meta tags');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Legal', 'Review ToS and Privacy');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Compliance', 'GDPR checks');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Export Data', 'Implement CSV export');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Import Data', 'Implement JSON import');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Batch Jobs', 'Queue background tasks');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Webhooks', 'Setup event notifications');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Integration', 'Third-party API linking');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'State Management', 'Refine client state');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Asset Pipeline', 'Optimize image loading');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Bundle Size', 'Reduce production bundle');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Error Handling', 'Global exception catchers');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Hotkeys', 'Implement shortcut keys');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Dark Mode', 'Implement theme support');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Offline Mode', 'Implement service workers');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Versioning', 'Manage API versioning');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Rate Limiting', 'Prevent abuse');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Data Integrity', 'Audit logs');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Permissions', 'Role based access');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'User Profile', 'Edit user settings');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Invitations', 'Referral system');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Billing', 'Stripe integration');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Reports', 'Generate project summary');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Wiki', 'Documentation space');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Slack Bot', 'Notification integration');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Cron Jobs', 'Schedule maintenance');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Profiling', 'Database performance');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Load Balancing', 'Distribute traffic');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Containerization', 'Docker files');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Orchestration', 'Kubernetes configs');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Infrastructure', 'Terraform scripts');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Cdn', 'Cloudfront setup');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Dns', 'Route53 config');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Domain', 'SSL cert management');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Firewall', 'Security groups');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'VPN', 'Internal access');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'SSH', 'Key management');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Secrets', 'Vault storage');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Encryption', 'Data at rest');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'TLS', 'In-transit security');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Cookies', 'Secure flag setting');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Headers', 'CORS policies');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Input Sanitization', 'XSS prevention');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'CSRF', 'CSRF token handling');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Content Security', 'CSP policy');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Linting', 'Style enforcement');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Formatting', 'Prettier config');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Testing', 'Integration tests');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'E2E Testing', 'Cypress tests');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Visual Regression', 'Snapshot testing');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Code Coverage', 'Istanbul report');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Benchmarks', 'Performance reports');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Changelog', 'Automatic versioning');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Releases', 'GitHub releases');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Versioning Strategy', 'SemVer adoption');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Dependency Audit', 'NPM audit');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Patch Management', 'Update packages');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Node Version', 'Upgrade LTS version');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Database Migration', 'Schema v2');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Index Tuning', 'B-tree balancing');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Slow Query Log', 'Enable analysis');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Explain Plans', 'Audit performance');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Connections', 'Connection pooling');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Vacuuming', 'Database maintenance');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Statistics', 'Update planner stats');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'WAL Logs', 'Archive logs');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Replica', 'Setup read replica');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Failover', 'Implement automatic switch');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Backup Check', 'Verify recovery');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Disaster Recovery', 'Document plan');
INSERT INTO "project_tasks" ("project_id", "title", "description") VALUES (1, 'Final Check', 'Prepare production');