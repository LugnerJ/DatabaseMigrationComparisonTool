DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER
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
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, name, description, status) VALUES (1, 'Alpha Project', 'Initial development project', 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Setup Database', 'Configure initial schema migration');
INSERT INTO users (username, email, bio) VALUES ('dev_one', 'dev1@example.com', 'Backend Developer');
INSERT INTO users (username, email, bio) VALUES ('dev_two', 'dev2@example.com', 'Frontend Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Build API', 'Create RESTful endpoints');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Refactor Auth', 'Improve security measures');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Review PRs', 'Check pull requests for quality');
INSERT INTO projects (owner_id, name, description, status) VALUES (2, 'Beta Project', 'Mobile application project', 'pending');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Design Wireframes', 'Prepare UX concepts');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Define Architecture', 'Select stack for mobile app');
INSERT INTO users (username, email, bio) VALUES ('qa_tester', 'qa@example.com', 'Quality Assurance');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'QA');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 3, 'Test Suite', 'Write unit tests');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 3, 'Bug Tracking', 'Log issues for sprint 1');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Release Planning', 'Prepare for version 1.0');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Optimization', 'Improve database queries');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 3, 'Security Audit', 'Conduct penetration test');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Prototype', 'Build working MVP');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Deploy', 'Initial deployment to staging');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Client Meeting', 'Review project milestones');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Update Documentation', 'Write user manual');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 3, 'Performance Review', 'Final QA check');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Final Cleanup', 'Close tickets');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 2, 'Dependency Check', 'Check for vulnerabilities');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 3, 'Compliance Check', 'Check against standards');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (1, 1, 'Deploy to Production', 'Go live');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Marketing Research', 'Analyze competitors');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Budget Review', 'Adjust project scope');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Team Sync', 'Weekly meeting');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Feedback Loop', 'Improve user experience');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Cloud Migration', 'Move to managed services');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Logging Implementation', 'Centralize logs');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Monitoring Setup', 'Add health checks');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Secret Management', 'Secure vault setup');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Backup Strategy', 'Automated snapshots');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Performance Monitoring', 'Load testing');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'CDN Configuration', 'Setup static content delivery');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'SSL Certificate Renewal', 'Update certificates');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Internal Tools', 'Create admin dashboard');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Feature Toggles', 'Implement staging flags');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Database Indexing', 'Optimize table access');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Query Optimization', 'Identify bottlenecks');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Cache Implementation', 'Reduce database load');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Cleanup Scripts', 'Delete old data');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Log Rotation', 'Configure service logs');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Access Control', 'Review IAM policies');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Health Checks', 'Verify uptime');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Capacity Planning', 'Estimate server costs');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Incident Response', 'Create runbook');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Disaster Recovery', 'Document plan');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'User Training', 'Prepare documentation');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'API Versioning', 'Draft new spec');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Environment Variables', 'Secure sensitive config');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Git Hooks', 'Lint code');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'CI Pipeline', 'Automate tests');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'CD Pipeline', 'Automate deployments');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Project Charter', 'Define goals');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Risk Analysis', 'List potential threats');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Stakeholder Sync', 'Send status report');
INSERT INTO project_tasks (project_id, assigned_to, title, details) VALUES (2, 2, 'Project Retrospective', 'Review learnings');