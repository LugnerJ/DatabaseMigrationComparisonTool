DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    full_name VARCHAR(512),
    department VARCHAR(100),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@sys.com', 'System Admin', 'IT');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem to cloud', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Database Setup', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Schema Migration', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Backup Config', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Security Hardening', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Firewall Rules', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'API Gateway', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Logging Setup', 'pending', 7);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Metric Collection', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Alerting Config', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Documentation', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'User Training', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Load Testing', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Penetration Test', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Final Review', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Decommission', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Audit Log', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Compliance Check', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'SSL Renewal', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Patching', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Disaster Recovery', 'pending', 25);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'High Availability', 'pending', 30);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Scaling Policy', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cost Analysis', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Optimization', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Deployment Script', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Rollback Plan', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Environment Sync', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cache Strategy', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'CDN Setup', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'DNS Update', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Traffic Routing', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Session Store', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'State Management', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Secret Management', 'pending', 7);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Encryption At Rest', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'TLS In Transit', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'VPN Access', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'IAM Role Setup', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Policy Review', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Access Logging', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Monitoring Agents', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Health Checks', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Node Exporters', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Container Registry', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Image Scanning', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Patch Automation', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'CI Pipeline', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'CD Pipeline', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Quality Gates', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Artifact Versioning', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Release Notes', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Versioning Policy', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Change Management', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Approval Workflow', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Ticket Linking', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Post Mortem', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Retrospective', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Backlog Cleanup', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Prioritization', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Requirement Analysis', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Feasibility Study', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Design Doc', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Architecture Review', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Security Review', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Performance Baseline', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Capacity Planning', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Hardware Selection', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Vendor Comparison', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Procurement', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Logistics', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Install Servers', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Network Cabling', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Power Setup', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cooling Check', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Rack Mapping', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cable Labeling', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Port Configuration', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Switch VLANs', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Firewall ACLs', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'VPN Gateway', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Load Balancer', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'DNS Cluster', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'DHCP Service', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'NTP Server', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'SMTP Relay', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'FTP Server', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'NFS Exports', 'pending', 6);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'SAN Storage', 'pending', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Backup Target', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Offsite Sync', 'pending', 12);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Cloud Bucket', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'S3 Access', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Object Lifecycle', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Data Archiving', 'pending', 8);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Purge Policy', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Index Creation', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Vacuuming', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Table Partitioning', 'pending', 15);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Query Profiling', 'pending', 10);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Statistics Update', 'pending', 2);