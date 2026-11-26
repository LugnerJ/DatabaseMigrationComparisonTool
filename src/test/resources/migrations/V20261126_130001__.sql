DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_manager;
DROP ROLE IF EXISTS app_user_dev;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user_manager;
GRANT developer_role TO app_user_dev;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES user_profiles(user_id),
    priority INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Lead Developer');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Project', 'Database migration tasks', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Schema Creation', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'User Setup', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Permission Granting', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Validation', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Backup', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Finalization', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Testing', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Deployment', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Log Check', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Audit', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Performance Tuning', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Index Creation', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Cleanup', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Documentation', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Security Review', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Compliance Check', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Load Balancing', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Network Config', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Storage Setup', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Monitoring', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Alerting', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Backup Rotation', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Syncing', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Refactoring', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Debugging', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Feature Request', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Bug Fixes', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Code Review', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Pull Request', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Merge Process', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Deployment Script', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'CI Setup', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'CD Setup', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Containerization', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Orchestration', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Environment Variables', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Secrets Management', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'SSL Config', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Firewall Rules', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Access Control', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Database Sharding', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Replication', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Cache Strategy', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Log Aggregation', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Metrics Tracking', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Dashboard Creation', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Anomaly Detection', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'User Support', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Onboarding', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Team Sync', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Retrospective', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Planning Session', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Backlog Grooming', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Prioritization', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Stakeholder Meeting', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Progress Reporting', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Risk Assessment', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Issue Triage', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Capacity Planning', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Resource Allocation', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Quality Assurance', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'UAT', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Release Planning', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Versioning', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Change Log', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Rollback Strategy', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Disaster Recovery', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Business Continuity', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Retention', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Privacy Policy', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'GDPR Compliance', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Access Logging', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Integrity Check', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Performance Baseline', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Benchmark', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Load Testing', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Stress Testing', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Chaos Engineering', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'API Documentation', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'SDK Development', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Plugin Development', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Theme Engine', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Localization', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Accessibility', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'SEO Optimization', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Mobile Responsive', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Email Marketing', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Analytics Integration', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'CRM Sync', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Lead Management', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Sales Automation', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Inventory Management', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Supply Chain Tracking', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Reporting Engine', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Visualization', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Warehousing', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'BI Integration', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'A/B Testing', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Growth Hacking', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Customer Success', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Knowledge Base', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'FAQ Management', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Community Management', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Social Media Setup', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Brand Guidelines', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Design System', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'UI Component Library', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'UX Prototyping', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Usability Study', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Content Strategy', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Copywriting', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Translation Workflow', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Asset Management', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Media Optimization', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Legal Review', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Copyright Registration', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Contract Management', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Financial Audit', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Tax Filing', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Payroll', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Benefits Administration', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Recruiting Pipeline', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Applicant Tracking', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Interview Process', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Offer Management', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Contract Negotiation', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Vendor Selection', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'SLA Management', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Performance Reviews', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Training Material', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Employee Handbook', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Culture Building', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Event Planning', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Office Logistics', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Security Protocols', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Disaster Recovery Drill', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Crisis Management', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Public Relations', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Press Release', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Investor Relations', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Annual Report', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Shareholder Meeting', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Dividend Processing', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Board Governance', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Regulatory Compliance', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Government Filing', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Industry Standards', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Certification Process', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'ISO Audit', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Sustainability Report', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'CSR Initiatives', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Ethical Compliance', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Anti-Corruption Policy', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Conflict of Interest', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Whistleblower Policy', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Privacy Review', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Third-party Audit', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Risk Management Plan', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Emergency Response', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Site Security', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Vendor Management', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Client Onboarding', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Contract Lifecycle', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Project Closeout', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Lessons Learned', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Archiving', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Decommissioning', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Resource Release', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Final Invoice', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Payment Processing', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Client Sign-off', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Satisfaction Survey', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Referral Request', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Testimonial Collection', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Case Study Drafting', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Publication', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Promotional Activity', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Renewal Discussion', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Upsell Proposal', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Account Review', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Relationship Building', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Strategic Planning', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Innovation Workshop', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Tech Radar Update', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'R&D', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Prototype Development', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Market Research', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Competitor Analysis', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Product Roadmap', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Feature Prioritization', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Release Candidate', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Beta Program', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Feedback Loop', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Iteration', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Product Launch', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Marketing Launch', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Sales Enablement', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Training Sessions', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Support Material', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Post-Launch Analysis', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Optimization Cycle', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Long-term Maintenance', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'End of Life Planning', 2, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Deprecation Notice', 1, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Migration Support', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Data Export', 1, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Final Cleanup', 2, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'System Shutdown', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Verification', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Report Generation', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Internal Announcement', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Team Debrief', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Project Review', 2, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Resource Reassignment', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Team Restructuring', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Management Handover', 1, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Final Review', 2, 1)