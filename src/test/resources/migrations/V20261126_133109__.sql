DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100),
    employee_code VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(15, 2),
    status VARCHAR(50),
    manager_id INT REFERENCES users(user_id),
    description TEXT,
    priority INT,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date DATE,
    contribution_score INT DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT,
    hours_allocated INT,
    performance_rating INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(500),
    description TEXT,
    due_date TIMESTAMP,
    is_finished BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    difficulty_level INT,
    category VARCHAR(100),
    milestone_name VARCHAR(255),
    notes TEXT,
    external_reference VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@org.com', 'IT', 'Manager');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'Planning');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Initial Setup', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Configuration', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Design', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'API Integration', 80);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Testing Phase', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deployment', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Maintenance', 100);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Documentation', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Training', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'QA', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Security Audit', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Client Review', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Signoff', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Feedback loop', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Tuning', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Caching Setup', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Logging', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Monitoring', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Backup Strategy', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cloud Migration', 90);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Roles', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'UI Polish', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Accessibility', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Compatibility', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cleanup', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Bug Fixes', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Feature Addition', 70);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Code Review', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Refactoring', 60);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Merge Process', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Release Prep', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Versioning', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Changelog', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Release', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Post-Mortem', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Archive', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Audit', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Compliance Check', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Regulatory Review', 40);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Stakeholder Update', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Risk Management', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Resource Planning', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Budget Reconciliation', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Vendor Management', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Legal Review', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Contract Review', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'IP Protection', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Marketing Collateral', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Launch Event', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Support Training', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Knowledge Transfer', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Operations Handover', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Report', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Retrospective', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Lessons Learned', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Closure', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Evaluation', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Survey', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Celebration', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Lessons Logged', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Project Summary', 8);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Invoice', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Vendor Payment', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Contract Closure', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Team Recognition', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Offboarding', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Asset Return', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Access Revocation', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Data Cleanup', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'File Archiving', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'System Shutdown', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Server Decommissioning', 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Post-Launch Audit', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Production Monitoring', 50);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Customer Feedback Analysis', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Improvement Roadmap', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Future Scope', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Team Feedback', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Individual Review', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Skill Gap Analysis', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Career Planning', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Mentor Assignment', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Training Plan', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Certification Support', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Process Optimization', 30);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Efficiency Metrics', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Tool Selection', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Vendor Evaluation', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Cost Benefit Analysis', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Business Case Update', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Strategic Alignment', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Quarterly Review', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Annual Planning', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Budgeting', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Forecasting', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Capacity Planning', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Resource Management', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Talent Acquisition', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Diversity Initiative', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Inclusion Workshop', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Corporate Social Responsibility', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Sustainability Plan', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Internal Branding', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Company Meeting Prep', 5)