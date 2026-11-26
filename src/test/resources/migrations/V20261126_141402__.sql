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
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    deadline DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    content TEXT,
    priority INTEGER,
    start_date DATE,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@corp.com');

INSERT INTO projects (owner_id, name, description, budget, status, deadline) 
VALUES (1, 'Alpha Project', 'Core infrastructure migration', 50000.00, 'active', '2025-12-31');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'developer');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Setup DB', 'Initialize base schema for the application', 1, '2024-01-01', '2024-02-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Setup Auth', 'Implement security controls', 1, '2024-01-15', '2024-02-15');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Setup API', 'Define endpoints', 2, '2024-02-01', '2024-03-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Setup UI', 'Design dashboard layout', 3, '2024-03-01', '2024-04-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Documentation', 'Write the technical documentation', 2, '2024-04-01', '2024-05-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Review', 'Perform peer code review', 1, '2024-05-01', '2024-06-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Performance Test', 'Run load tests', 1, '2024-06-01', '2024-07-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Fix Bugs', 'Resolve identified issues', 1, '2024-07-01', '2024-08-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Deploy', 'Production release', 1, '2024-08-01', '2024-08-15');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Monitoring', 'Configure logs', 2, '2024-08-16', '2024-09-01');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Cleanup', 'Remove temporary tables', 3, '2024-09-01', '2024-09-10');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Backup', 'Final database export', 1, '2024-09-11', '2024-09-12');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Close Project', 'Mark project status completed', 1, '2024-09-13', '2024-09-14');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Retrospective', 'Discuss lessons learned', 2, '2024-09-15', '2024-09-16');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Sign off', 'Approval from management', 1, '2024-09-17', '2024-09-18');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Asset Release', 'Return hardware', 3, '2024-09-19', '2024-09-20');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Knowledge Transfer', 'Document handover', 2, '2024-09-21', '2024-09-22');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Storage Archiving', 'Archive logs', 3, '2024-09-23', '2024-09-24');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Project Shutdown', 'Delete temporary storage', 2, '2024-09-25', '2024-09-26');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Email Archiving', 'Save project correspondence', 3, '2024-09-27', '2024-09-28');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Inventory Report', 'Audit physical assets', 2, '2024-09-29', '2024-09-30');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Financial Closure', 'Final budget accounting', 1, '2024-10-01', '2024-10-02');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Vendor Review', 'Final payment check', 2, '2024-10-03', '2024-10-04');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Quality Review', 'End of project quality audit', 2, '2024-10-05', '2024-10-06');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Performance Metrics', 'Compile final report', 2, '2024-10-07', '2024-10-08');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Team Feedback', 'Conduct surveys', 3, '2024-10-09', '2024-10-10');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Board Presentation', 'Final summary for board', 1, '2024-10-11', '2024-10-12');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Asset disposal', 'Dispose of old servers', 3, '2024-10-13', '2024-10-14');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Final Meeting', 'Congratulate team', 1, '2024-10-15', '2024-10-15');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Resource Allocation', 'Release staff', 1, '2024-10-16', '2024-10-17');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Legal Compliance', 'Compliance check', 1, '2024-10-18', '2024-10-19');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'System decommissioning', 'Shutdown staging environments', 2, '2024-10-20', '2024-10-21');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Records Retention', 'Move files to secure storage', 2, '2024-10-22', '2024-10-23');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Project Wiki', 'Lock down project pages', 3, '2024-10-24', '2024-10-25');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Access Revocation', 'Remove system permissions', 1, '2024-10-26', '2024-10-27');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Final Report submission', 'Submit to executive office', 1, '2024-10-28', '2024-10-29');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Data integrity audit', 'Final DB audit', 1, '2024-10-30', '2024-10-31');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Server health check', 'Final check', 2, '2024-11-01', '2024-11-02');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Documentation cleanup', 'Formatting', 3, '2024-11-03', '2024-11-04');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Cleanup logs', 'Delete old logs', 3, '2024-11-05', '2024-11-06');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Project closure event', 'Dinner', 2, '2024-11-07', '2024-11-08');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Certificate issuance', 'Issue completion certs', 2, '2024-11-09', '2024-11-10');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Final Budget reconciliation', 'Verify expenses', 1, '2024-11-11', '2024-11-12');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'User training closure', 'Final training signoffs', 2, '2024-11-13', '2024-11-14');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Final status report', 'Create final slides', 1, '2024-11-15', '2024-11-16');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Storage release', 'Unmount volumes', 2, '2024-11-17', '2024-11-18');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Post project review', 'Meeting with sponsors', 1, '2024-11-19', '2024-11-20');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Infrastructure shutdown', 'Final power down', 1, '2024-11-21', '2024-11-22');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Project sign-off document', 'Final signature', 1, '2024-11-23', '2024-11-24');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Project archive storage', 'Burn to tape', 3, '2024-11-25', '2024-11-26');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'End of Project audit', 'Last check', 1, '2024-11-27', '2024-11-28');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Final team meeting', 'Goodbyes', 3, '2024-11-29', '2024-11-30');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Administrative tasks', 'Close ticket system', 2, '2024-12-01', '2024-12-02');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Final cleanup', 'Empty trash', 3, '2024-12-03', '2024-12-04');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Project closing ceremony', 'Party', 3, '2024-12-05', '2024-12-06');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Handover meeting', 'Final transfer', 2, '2024-12-07', '2024-12-08');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Data retention policy check', 'Final check', 1, '2024-12-09', '2024-12-10');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Final server audit', 'Security', 1, '2024-12-11', '2024-12-12');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Financial audit closure', 'Budget sign off', 1, '2024-12-13', '2024-12-14');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Infrastructure cleanup', 'Physical site', 2, '2024-12-15', '2024-12-16');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Final report archiving', 'Digital library', 2, '2024-12-17', '2024-12-18');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'User group notification', 'Final email', 3, '2024-12-19', '2024-12-20');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'System access purge', 'Disable accounts', 1, '2024-12-21', '2024-12-22');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Asset registration', 'Update inventory', 2, '2024-12-23', '2024-12-24');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Project conclusion statement', 'Final entry', 1, '2024-12-25', '2024-12-26');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 2, 'Archive audit log', 'Final step', 2, '2024-12-27', '2024-12-28');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Project status change', 'Completed', 1, '2024-12-29', '2024-12-30');

INSERT INTO project_tasks (project_id, assigned_to, title, content, priority, start_date, due_date)
VALUES (1, 1, 'Project total lock', 'Final step', 1, '2024-12-31', '2024-12-31');