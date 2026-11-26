DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    department VARCHAR(100),
    employee_id VARCHAR(50) UNIQUE,
    profile_picture_url VARCHAR(500),
    is_verified BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_system(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    category VARCHAR(100),
    tags VARCHAR(255),
    client_name VARCHAR(255),
    project_code VARCHAR(50) UNIQUE,
    location VARCHAR(255),
    milestones_count INTEGER DEFAULT 0,
    total_hours_estimated INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_system(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    contract_start DATE,
    contract_end DATE,
    status VARCHAR(50),
    notes TEXT,
    allocated_hours_per_week INTEGER,
    performance_rating DECIMAL(3, 2)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_system(id),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    priority VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    completed_at TIMESTAMP WITH TIME ZONE,
    parent_task_id INTEGER REFERENCES project_tasks(id),
    dependency_task_id INTEGER REFERENCES project_tasks(id),
    milestone_id INTEGER,
    progress_percentage INTEGER DEFAULT 0,
    complexity_score INTEGER,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_user_role;
GRANT SELECT, INSERT, UPDATE ON users_system TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT app_user_role TO app_admin;
INSERT INTO users_system (username, email, bio) VALUES ('admin_user', 'admin@internal.corp', 'System Administrator');
INSERT INTO projects (name, project_code, budget) VALUES ('Main System Migration', 'MIG-001', 50000.00);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Initial Schema Setup', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Security Configuration', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'User Roles Assignment', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Data Validation Logic', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Performance Tuning', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Integration Hook', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Strategy', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Monitoring Setup', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Load Testing', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Logging Implementation', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Auth Module Update', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Encryption Migration', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cache Layer Review', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Cleanup Old Tables', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Documentation Update', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Compliance Check', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Review', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deployment Prep', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Release Notes', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Post-Deployment Test', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Rollback Plan Refinement', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Stakeholder Briefing', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Asset Cleanup', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Metric Collection', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Audit Log Rotation', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Session Timeout Update', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Encryption Key Rotation', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Dependency Update', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'CI/CD Pipeline Fix', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Container Optimization', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Storage Scaling', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Network Policy Review', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Secret Management', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Index Audit', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Query Plan Analysis', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Deadlock Prevention', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Concurrency Test', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Volume Setup', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Backup Retention Policy', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Log Aggregation Setup', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Error Tracking Integration', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Healthcheck Endpoint', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Readiness Probe', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Liveness Probe', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Resource Quota Adjustment', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Service Mesh Config', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Ingress Rules Review', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'TLS Certificate Renewal', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Domain Mapping', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Redirection Logic', 'PENDING');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Static Asset CDN Config', 'PENDING')