DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget DECIMAL(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;

INSERT INTO users (username, email, account_balance, profile_data) VALUES ('admin_user', 'admin@example.com', 1000.00, 'System Administrator');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Database Schema Design', 'Creating initial table structure', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'API Implementation', 'Restful endpoints', 40);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Frontend Setup', 'Basic react boilerplate', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Unit Testing', 'Writing coverage for core logic', 30);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Security Audit', 'Reviewing endpoints', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Documentation', 'Writing API docs', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Deployment', 'AWS setup', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Cache optimization', 'Redis integration', 25);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Logging', 'Centralized logging', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Monitoring', 'Prometheus setup', 12);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Error Handling', 'Global middleware', 7);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Data Backup', 'S3 bucket sync', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Load Testing', 'K6 scripts', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'SEO Analysis', 'Meta tags implementation', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Auth Module', 'JWT and session management', 40);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Database Migration', 'Initial schema seed', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'UI Design', 'Figma prototypes', 50);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Accessibility', 'WAI-ARIA compliance', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Performance Tuning', 'Query optimization', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'CI/CD Pipeline', 'GitHub Actions', 25);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Internationalization', 'i18n support', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Form Validation', 'Client and server side', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Responsive Design', 'Mobile-first styling', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'State Management', 'Redux slice design', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Websockets', 'Realtime updates', 25);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Email Integration', 'Transactional email setup', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Image Upload', 'S3 integration', 12);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Search Implementation', 'Full text search indexing', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Notifications', 'User alert system', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Dashboarding', 'Admin panel widgets', 30);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Analytics Integration', 'Tracking user metrics', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Legal Policies', 'GDPR compliance', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Beta Testing', 'QA session', 40);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Bug Fixing', 'Initial cycle', 60);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Client Onboarding', 'Tutorials', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Support System', 'Ticketing logic', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Market Research', 'Industry trends', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Version Control', 'Repo structure', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Hosting Config', 'VPC and Subnets', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Asset Optimization', 'Compression', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'SEO Content', 'Landing page copy', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Social Media Setup', 'Brand profiles', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Payment Gateway', 'Stripe integration', 30);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Discount Logic', 'Promo code system', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Analytics Reporting', 'PDF generation', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'User Settings', 'Profile management', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Password Recovery', 'Forgot password flows', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Avatar Upload', 'Image processing', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Terms of Service', 'Drafting', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Privacy Policy', 'Drafting', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Cookie Banner', 'Compliance widget', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Feedback Form', 'Collection module', 7);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Referral Program', 'Invite logic', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Dark Mode', 'Theme switcher', 12);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Keyboard Shortcuts', 'Efficiency tools', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Print Support', 'CSS media print', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Offline Mode', 'Service workers', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Browser Compatibility', 'IE/Safari checks', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Accessibility Audit', 'Screen reader check', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Security Headers', 'Content-Security-Policy', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'DDoS Protection', 'Cloudflare config', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Database Cleanup', 'Retention policy', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Log Rotation', 'Server maintenance', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Incident Response', 'Playbooks', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Capacity Planning', 'Scalability analysis', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Team Training', 'Knowledge transfer', 20);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Final Build', 'Release candidate', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Post-Launch Review', 'Retrospective', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'User Onboarding', 'Guides', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Data Export', 'CSV downloader', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Data Import', 'Batch uploader', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Feature Flagging', 'Toggle service', 12);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'API Rate Limiting', 'Throttling', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Caching Strategy', 'CDN implementation', 15);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'SEO Metadata', 'Dynamic rendering', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'XML Sitemap', 'Automated generation', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Robot Txt', 'Configuration', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Favicon Suite', 'Multi-device support', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Open Graph Tags', 'Social sharing previews', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Twitter Cards', 'Social sharing previews', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Structured Data', 'Schema markup', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Canonical Tags', 'Deduplication', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, '404 Page', 'Custom design', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Maintenance Page', 'Down time UI', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Terms Link', 'Footer update', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Contact Form', 'Recaptcha integration', 8);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Global Styles', 'Tailwind setup', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Component Library', 'Design system', 40);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Storybook', 'Documentation site', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Code Linting', 'ESLint config', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Code Formatting', 'Prettier config', 2);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Husky Hooks', 'Pre-commit checks', 3);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'TypeScript Config', 'Strict mode', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Build Scripts', 'Webpack/Vite config', 10);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Dependency Update', 'Audit deps', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Node Versioning', 'NVM config', 1);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'Project Initialization', 'Finalizing', 5);
INSERT INTO project_tasks (project_id, task_name, task_description, estimated_hours) VALUES (1, 'End of Migration', 'Close scripts', 1);