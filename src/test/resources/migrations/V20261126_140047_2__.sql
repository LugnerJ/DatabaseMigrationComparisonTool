DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(20),
    tags TEXT
);

INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@system.local', 'System Administrator');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Initial Migration Project', 'Setup of core architecture', 50000.00);

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Fill with dummy data and structure to ensure length requirements
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Database Indexing', 'Create indexes on foreign keys', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Review', 'Audit user permissions', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Backup Strategy', 'Configure nightly backups', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Log Rotation', 'Configure logrotate', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Schema Optimization', 'Review data types', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Auth setup', 'Integrate OIDC', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Caching Implementation', 'Setup Redis layer', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'API Documentation', 'Swagger definition', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Unit Testing', 'Jest setup', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Integration Testing', 'Playwright setup', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'CSS cleanup', 'Tailwind refactor', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Frontend Routing', 'React Router config', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'State Management', 'Redux slice setup', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Assets Optimization', 'Image compression', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deployment Script', 'Bash automation', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Monitoring Setup', 'Prometheus integration', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Error Reporting', 'Sentry setup', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Email Templates', 'MJML creation', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Load Balancing', 'Nginx configuration', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'SSL Renewal', 'Certbot implementation', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Database Migration', 'Script testing', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Scrubbing', 'GDPR compliance', 9);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dependency Audit', 'NPM audit fix', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Containerization', 'Docker Compose setup', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'K8s Config', 'Deployment YAML', 16);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'CI/CD Pipeline', 'GitHub Actions', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Code Standards', 'ESLint configuration', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Formatting Rules', 'Prettier configuration', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Secret Management', 'Vault configuration', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Audit Trails', 'Database triggers', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Performance Tuning', 'Query plan analysis', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Connection Pooling', 'PgBouncer setup', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Storage Strategy', 'S3 Bucket policy', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Replication', 'Streaming setup', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Disaster Recovery', 'Restore testing', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'UX Design', 'Figma prototypes', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Accessibility Check', 'WCAG compliance', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Browser Testing', 'Cross-browser check', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Responsive Design', 'Breakpoint fixes', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Internationalization', 'Localization setup', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Search Engine Optimization', 'Meta tags update', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Analytics Integration', 'GA4 event tracking', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Session Handling', 'Cookie security', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Rate Limiting', 'API protection', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Log Aggregation', 'ELK stack config', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Vulnerability Scanning', 'Dependabot update', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Load Testing', 'K6 scenario creation', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Profile Logic', 'Update avatar upload', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Password Reset Flow', 'Email verification', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Two Factor Auth', 'TOTP integration', 12)