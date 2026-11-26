DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INT DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    priority VARCHAR(20),
    estimated_hours INT,
    actual_hours INT,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (owner_id, project_name, description, status, budget) VALUES (1, 'Alpha Migration', 'Migration of legacy systems', 'active', 50000.00);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Initial Database Schema Setup', 'in_progress', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Migration Scripting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Unit Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'User Role Mapping', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Performance Tuning', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Review', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Compliance Check', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Deployment', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Documentation Update', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stakeholder Briefing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Backup Verification', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Resource Allocation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Audit Logging', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Exception Handling', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Load Balancing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Network Configuration', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Firewall Rules', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Access Control Review', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Integrity Check', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Storage Optimization', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cache Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Session Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Encryption Implementation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'API Documentation', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Test Data Generation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Integration Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Regression Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Beta Release', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Feedback Collection', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Refactoring', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Dependency Update', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Code Review', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Environment Setup', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Monitoring Setup', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Alerting Configuration', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Log Aggregation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Telemetry Setup', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Deployment Scripting', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Rollback Planning', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Disaster Recovery Plan', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Capacity Planning', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vendor Management', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Compliance Reporting', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Training Material', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'User Acceptance Test', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Approval', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Decommissioning', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Migration Completion', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Migration Support', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Review', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Handover', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Archive Data', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Closure', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Lessons Learned', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Team Recognition', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Feedback Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Process Optimization', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Future Roadmap', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Cost Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Inventory Check', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Asset Tagging', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Hardware Refresh', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Software License Audit', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Contract Review', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Level Agreement', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Performance Monitoring', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Throughput Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Latency Optimization', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Database Indexing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Query Optimization', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Connection Pooling', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Replica Setup', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Failover Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Replication Check', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Consistent Hashing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Partitioning Scheme', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Backup Schedule', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Restore Testing', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Snapshot Policy', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Retention Policy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Compliance Archiving', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Encryption at Rest', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'TLS Configuration', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Identity Provider Setup', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SSO Implementation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'MFA Enforcement', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Role Based Access', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Audit Logging Setup', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Anomaly Detection', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'DDoS Protection', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'WAF Deployment', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Content Delivery Network', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Edge Caching', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Origin Shield', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'DNS Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SSL Certificate Renewal', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Health Check Setup', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Auto Scaling Configuration', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Load Test Scenarios', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stress Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Spike Testing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Endurance Testing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Accessibility Review', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Internationalization', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Localization', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Performance Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Bug Triage', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Fix Deployment', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Production Validation', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Smoke Testing', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sanity Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Regression Suite', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Continuous Integration', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Continuous Deployment', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Release Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Change Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Incident Response', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Problem Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Knowledge Management', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Capacity Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Availability Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Catalogue', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Level Reporting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stakeholder Communication', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Steering Committee', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Charter', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'WBS Creation', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Critical Path Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Gantt Chart Update', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Risk Assessment', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Issue Logging', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Task Tracking', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Status Reporting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Resource Load Balancing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Budget Tracking', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Scope Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Quality Assurance', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Configuration Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Version Control', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Branching Strategy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Merging Strategy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Pull Request Review', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Build Automation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Artifact Repository', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Containerization', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Orchestration Setup', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Mesh', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'API Gateway', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Microservices Architecture', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Distributed Tracing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Centralized Logging', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Metric Collection', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Dashboard Creation', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Alert Tuning', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Site Reliability Engineering', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Level Objectives', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Error Budget Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Mortem Analysis', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Blame-free Culture', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Operational Readiness', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Runbook Documentation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Training Sessions', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Knowledge Base Update', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Peer Review', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Mentorship', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Team Building', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Strategic Alignment', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Tactical Planning', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Goal Setting', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Key Results Definition', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Progress Tracking', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Performance Review', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Reward and Recognition', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Organizational Change', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stakeholder Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Conflict Resolution', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Negotiation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Decision Making', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Leadership Development', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Talent Acquisition', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Onboarding', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Offboarding', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Culture Shaping', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Diversity and Inclusion', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Corporate Social Responsibility', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Ethical Governance', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Environmental Impact', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Social Impact', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Economic Viability', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Long-term Sustainability', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Innovation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Research and Development', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Market Analysis', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Competitor Benchmarking', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Customer Insight', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Product Roadmap', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Feature Prioritization', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'User Story Mapping', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Backlog Grooming', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sprint Planning', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Daily Standup', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sprint Review', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sprint Retrospective', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Velocity Tracking', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Burn-down Chart', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cumulative Flow', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cycle Time Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Lead Time Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Throughput Measurement', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Process Mapping', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Value Stream Mapping', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Waste Identification', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Continuous Improvement', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Agile Coaching', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Lean Thinking', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Kanban Implementation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Scrum Implementation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'DevOps Culture', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Infrastructure as Code', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Configuration Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Automation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Compliance as Code', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Quality Gates', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Automated Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Performance Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Testing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Usability Testing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Compatibility Testing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Exploratory Testing', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Session-based Testing', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Test Data Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Test Environment Provisioning', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Defect Tracking', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Root Cause Analysis', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Corrective Action', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Preventive Action', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Risk Register', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Risk Mitigation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Risk Avoidance', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Risk Transfer', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Risk Acceptance', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Contingency Planning', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Resource Planning', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Skill Matrix', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Training Needs Analysis', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Budget Forecasting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vendor Selection', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Contract Negotiation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Legal Compliance', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'IP Rights Protection', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Privacy Regulation', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Export Control', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Tax Compliance', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Financial Reporting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Internal Audit', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'External Audit', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Governance Framework', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Policy Development', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Process Standardization', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Continuous Improvement', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Change Control Board', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Emergency Change Process', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Standard Change Process', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Request Process', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Problem Resolution', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Knowledge Base Maintenance', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Asset Lifecycle Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Software License Compliance', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Hardware Disposal', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Sanitization', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Hardening', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Patch Management', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vulnerability Assessment', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Penetration Testing', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Awareness', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Physical Security', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Logical Security', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Business Continuity', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Crisis Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Communications Plan', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Public Relations', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Investor Relations', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Internal Communications', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'External Stakeholders', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Customer Support', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Service Desk', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'User Training', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Documentation Review', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'User Feedback Loop', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Satisfaction Survey', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Churn Analysis', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Market Expansion', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Product Diversification', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Partnership Development', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sales Strategy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Marketing Strategy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Lead Generation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Conversion Optimization', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Customer Retention', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Brand Management', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Social Media Strategy', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Content Strategy', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SEO Strategy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SEM Strategy', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Analytics Implementation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Warehouse Setup', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'BI Reporting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Predictive Analytics', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Machine Learning Model', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Governance', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Quality Management', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Master Data Management', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Integration', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'ETL Process', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Pipeline Monitoring', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Validation', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Error Reporting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Cataloging', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Metadata Management', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Access Control Audit', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Logging', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Intrusion Detection', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vulnerability Scanning', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Threat Intelligence', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Incident Management', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Forensics', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Recovery Procedures', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Business Impact Analysis', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Gap Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Strategy Review', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Process Optimization', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Innovation Roadmap', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Change Management Training', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Internal Portal Update', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stakeholder Feedback Report', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Signoff', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Closeout Document', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'System Handover', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Support Transition', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Lessons Learned Workshop', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Budget Reconciliation', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Resource Release', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Project Celebration', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Archival of Documentation', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Deletion', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup of Test Data', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Decommissioning of Environments', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Compliance Check', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Audit Report', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Implementation Review', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stakeholder Satisfaction Survey', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Presentation', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Closing Meeting', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Database Cleanup', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Server Decommissioning', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Network Cleanup', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Review Closing', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Compliance Audit Closure', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Resource Reassignment', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Knowledge Transfer Completion', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final System Backup', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Offsite Storage Check', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vendor Contract Closure', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Account Deactivation', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Access Removal', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Log Deletion', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Asset Return', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Reporting', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Status Archive', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Record Keeping', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Archiving', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'System Decommissioning', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Project Review', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Feedback Submission', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Close Project Folder', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Release Project Resources', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Archive Project Files', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Close Communication Channels', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Update Project Portfolio', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Quality Assurance Report', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Financial Report', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Completion Notification', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Project Analysis', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Project Review', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Closing Statement', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Archive All Data', 'pending', 'high');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Secure Deletion of Sensitive Information', 'pending', 'critical');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Cleanup', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Project Termination', 'pending', 'medium');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup Finalized', 'pending', 'low');
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Migration Process Successfully Ended', 'pending', 'critical');