DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS readonly_analyst;

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority SMALLINT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 1)
);

GRANT SELECT ON users TO readonly_analyst;
GRANT SELECT ON projects TO readonly_analyst;
GRANT SELECT ON project_tasks TO readonly_analyst;
GRANT SELECT, INSERT, UPDATE ON users, projects, project_tasks, project_members TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;

INSERT INTO users (username, email, role_level) VALUES ('admin_sys', 'admin@corp.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Alpha', 50000.00, 'ACTIVE', 1);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 20.5);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Documentation', 2, 10.0);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET priority_score = (CASE WHEN budget > 40000 THEN 10 ELSE 5 END);
UPDATE project_tasks SET estimated_hours = estimated_hours + 1.5 WHERE priority = 1;

INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 2, 'CONTRIBUTOR');
INSERT INTO users (username, email, role_level) SELECT 'batch_user_' || i, 'batch_' || i || '@test.com', 1 FROM generate_series(1, 10) s(i);

UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) 
SELECT 1, 'Auto Task ' || i, 3, 5.0 FROM generate_series(1, 5) s(i);

ALTER TABLE users ADD COLUMN department VARCHAR(100) DEFAULT 'Engineering';
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
UPDATE users SET department = 'Management' WHERE role_level > 8;
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 75000.00, 'PLANNED');
UPDATE project_tasks SET is_completed = TRUE WHERE task_description LIKE 'Initial%';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Design Phase', 1, 40.0);
UPDATE projects SET metadata_info = 'High priority project for Q4' WHERE project_name = 'Beta';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_sys';
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (2, 1, 'MANAGER');
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'LOW';
UPDATE project_tasks SET severity_level = 'CRITICAL' WHERE priority = 1;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours, severity_level) VALUES (1, 'Cleanup', 3, 2.0, 'LOW');
UPDATE users SET is_active = FALSE WHERE username LIKE 'batch_user_1%';
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma', 10000.00, 'HOLD');
UPDATE projects SET metadata_info = 'Archived project' WHERE status = 'HOLD';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE is_completed = FALSE;

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
UPDATE projects SET version_tag = 'v1.0';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Review', 2, 5.0);
UPDATE users SET role_level = 2 WHERE role_level = 1;
UPDATE projects SET budget = budget * 1.1 WHERE status = 'ACTIVE';
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (1, 3, 'VIEWER');
UPDATE project_tasks SET task_description = upper(task_description);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_sys';
INSERT INTO projects (project_name, budget, status) VALUES ('Delta', 20000.00, 'ACTIVE');
UPDATE projects SET priority_score = priority_score + 1 WHERE status = 'ACTIVE';
UPDATE project_tasks SET estimated_hours = 0 WHERE is_completed = TRUE;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Setup Repo', 1, 8.0);
UPDATE users SET department = 'Operations' WHERE department = 'Engineering' AND role_level < 3;
UPDATE projects SET metadata_info = 'Standard infrastructure' WHERE project_name = 'Delta';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Gamma';
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (3, 2, 'MANAGER');
UPDATE project_tasks SET priority = 2 WHERE priority = 3;
UPDATE projects SET budget = 99999 WHERE budget > 80000;
UPDATE users SET username = 'super_admin' WHERE username = 'admin_sys';
UPDATE projects SET status = 'COMPLETED' WHERE status = 'HOLD';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Final Audit', 1, 12.0);
UPDATE users SET role_level = 3 WHERE username = 'dev_one';
ALTER TABLE users ADD COLUMN internal_code INTEGER DEFAULT 0;
UPDATE users SET internal_code = user_id * 100;
UPDATE projects SET version_tag = 'v1.1' WHERE project_name = 'Alpha';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Maintenance', 2, 4.0);
UPDATE projects SET budget = budget - 500 WHERE budget > 10000;
UPDATE users SET department = 'DevOps' WHERE department = 'Engineering' AND role_level > 3;
UPDATE project_tasks SET severity_level = 'MEDIUM' WHERE priority = 2;
UPDATE projects SET metadata_info = 'Revitalized' WHERE project_name = 'Gamma';
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (2, 4, 'CONTRIBUTOR');
UPDATE project_tasks SET is_completed = FALSE WHERE estimated_hours > 0;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(20) DEFAULT 'PERM';
UPDATE users SET contract_type = 'CONTRACTOR' WHERE role_level = 2;
UPDATE projects SET status = 'ACTIVE' WHERE budget > 50000;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Deploy', 1, 6.0);
UPDATE users SET is_active = TRUE WHERE username LIKE 'batch%';
UPDATE projects SET version_tag = 'v1.2' WHERE status = 'COMPLETED';
UPDATE project_tasks SET severity_level = 'HIGH' WHERE estimated_hours > 15;
UPDATE projects SET metadata_info = 'Priority Update' WHERE priority_score > 5;
UPDATE users SET role_level = role_level + 1 WHERE department = 'DevOps';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Support', 3, 2.0);
UPDATE projects SET budget = budget + 100 WHERE project_name = 'Beta';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE is_completed = TRUE;
UPDATE users SET internal_code = internal_code + 1 WHERE is_active = TRUE;
UPDATE projects SET status = 'PLANNED' WHERE project_name = 'Alpha' AND budget < 10000;
INSERT INTO project_members (project_id, user_id, permission_level) VALUES (3, 5, 'VIEWER');
UPDATE project_tasks SET priority = 1 WHERE priority = 2 AND severity_level = 'MEDIUM';
UPDATE users SET phone_number = '000-0000' WHERE phone_number IS NULL;
UPDATE projects SET metadata_info = 'Review pending' WHERE status = 'PLANNED';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE due_date IS NULL;
UPDATE users SET contract_type = 'PERM' WHERE department = 'Management';
UPDATE projects SET version_tag = 'v2.0' WHERE budget > 60000;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Refactor', 1, 15.0);
UPDATE users SET is_active = FALSE WHERE department = 'Operations' AND role_level < 2;
UPDATE projects SET priority_score = 1 WHERE project_name = 'Delta';
UPDATE project_tasks SET severity_level = 'CRITICAL' WHERE task_description LIKE 'Refactor%';
UPDATE users SET department = 'Executive' WHERE username = 'super_admin';
UPDATE projects SET budget = budget * 0.95 WHERE budget > 20000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Maintenance';
UPDATE users SET phone_number = '999-9999' WHERE department = 'Executive';
UPDATE projects SET metadata_info = 'Completed successfully' WHERE status = 'COMPLETED' AND version_tag = 'v2.0';
UPDATE project_tasks SET estimated_hours = estimated_hours + 0.5 WHERE severity_level = 'HIGH';
UPDATE users SET internal_code = 9999 WHERE username = 'super_admin';
UPDATE projects SET version_tag = 'v2.1' WHERE budget > 70000;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Client Meeting', 3, 2.0);
UPDATE users SET is_active = TRUE WHERE username = 'super_admin';
UPDATE projects SET status = 'ACTIVE' WHERE status = 'PLANNED' AND budget > 30000;
UPDATE project_tasks SET priority = 3 WHERE priority = 1 AND estimated_hours < 5;
UPDATE users SET contract_type = 'CONTRACTOR' WHERE department = 'DevOps';
UPDATE projects SET metadata_info = 'Updated' WHERE metadata_info IS NULL;
UPDATE project_tasks SET severity_level = 'LOW' WHERE severity_level IS NULL;
UPDATE users SET department = 'HR' WHERE username = 'batch_user_2';
UPDATE projects SET priority_score = 0 WHERE status = 'COMPLETED';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE project_id = 1;
UPDATE users SET role_level = 10 WHERE username = 'super_admin';
UPDATE projects SET budget = budget + 50 WHERE project_name = 'Gamma';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '1 day' WHERE priority = 1;
UPDATE users SET phone_number = '111-2222' WHERE department = 'HR';
UPDATE projects SET version_tag = 'v0.9' WHERE status = 'ACTIVE' AND budget < 20000;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Review Docs', 2, 3.0);
UPDATE users SET internal_code = 1234 WHERE username = 'dev_one';
UPDATE projects SET status = 'COMPLETED' WHERE budget < 15000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_description LIKE 'Support%';
UPDATE users SET contract_type = 'PERM' WHERE username = 'super_admin';
UPDATE projects SET metadata_info = 'Finished' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 1 WHERE task_description LIKE 'Review%';
UPDATE users SET department = 'IT' WHERE department = 'Operations';
UPDATE projects SET priority_score = 5 WHERE budget > 30000;
UPDATE project_tasks SET severity_level = 'MEDIUM' WHERE priority = 2;
UPDATE users SET is_active = TRUE WHERE department = 'IT';
UPDATE projects SET version_tag = 'v3.0' WHERE budget > 50000;
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Finalize', 1, 10.0);
UPDATE users SET role_level = 2 WHERE department = 'IT';
UPDATE projects SET status = 'ACTIVE' WHERE status = 'COMPLETED' AND budget > 40000;
UPDATE project_tasks SET is_completed = FALSE WHERE priority = 1;
UPDATE users SET contract_type = 'PERM' WHERE department = 'IT';
UPDATE projects SET metadata_info = 'Active production' WHERE status = 'ACTIVE';
UPDATE project_tasks SET severity_level = 'CRITICAL' WHERE priority = 1;
UPDATE users SET internal_code = 5555 WHERE department = 'IT';
UPDATE projects SET budget = budget * 1.05 WHERE status = 'ACTIVE';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE project_id = 2;
UPDATE users SET phone_number = '333-4444' WHERE department = 'IT';
UPDATE projects SET version_tag = 'v3.1' WHERE version_tag = 'v3.0';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Security Review', 1, 12.0);
UPDATE users SET is_active = TRUE WHERE is_active = FALSE;
UPDATE projects SET status = 'ACTIVE' WHERE priority_score > 0;
UPDATE project_tasks SET priority = 3 WHERE is_completed = TRUE;
UPDATE users SET contract_type = 'PERM' WHERE contract_type = 'CONTRACTOR';
UPDATE projects SET metadata_info = 'Global Status Update' WHERE status = 'ACTIVE';
UPDATE project_tasks SET severity_level = 'LOW' WHERE priority = 3;
UPDATE users SET internal_code = 99999 WHERE username = 'super_admin';
UPDATE projects SET budget = 100000 WHERE budget > 90000;
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '3 days' WHERE severity_level = 'CRITICAL';
UPDATE users SET department = 'Global' WHERE department = 'Executive';
UPDATE projects SET version_tag = 'final' WHERE status = 'ACTIVE' AND version_tag = 'v3.1';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Shutdown', 3, 1.0);
UPDATE users SET role_level = 10 WHERE department = 'Global';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Delta';
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Shutdown';
UPDATE users SET phone_number = '000-1111' WHERE department = 'Global';
UPDATE projects SET metadata_info = 'Archived Global' WHERE project_name = 'Delta';
UPDATE project_tasks SET estimated_hours = 0.5 WHERE task_description = 'Shutdown';
UPDATE users SET internal_code = 0 WHERE internal_code IS NULL;
UPDATE projects SET version_tag = 'archive' WHERE status = 'COMPLETED';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Closure', 2, 2.0);
UPDATE users SET is_active = TRUE WHERE username = 'batch_user_1';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Gamma';
UPDATE project_tasks SET priority = 1 WHERE task_description = 'Closure';
UPDATE users SET contract_type = 'PERM' WHERE department = 'Global';
UPDATE projects SET metadata_info = 'Resumed' WHERE project_name = 'Gamma';
UPDATE project_tasks SET severity_level = 'MEDIUM' WHERE priority = 2;
UPDATE users SET internal_code = 1 WHERE username = 'batch_user_1';
UPDATE projects SET budget = 15000 WHERE project_name = 'Gamma';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '10 days' WHERE priority = 2;
UPDATE users SET phone_number = '888-8888' WHERE username = 'batch_user_1';
UPDATE projects SET version_tag = 'active' WHERE project_name = 'Gamma';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Verification', 1, 2.0);
UPDATE users SET role_level = 1 WHERE department = 'HR';
UPDATE projects SET status = 'COMPLETED' WHERE budget < 12000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Verification';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Final Review' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 0 WHERE is_completed = TRUE;
UPDATE users SET internal_code = 2 WHERE username = 'batch_user_2';
UPDATE projects SET budget = budget * 0.9 WHERE status = 'COMPLETED';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE project_id = 3;
UPDATE users SET phone_number = '777-7777' WHERE username = 'batch_user_2';
UPDATE projects SET version_tag = 'vfinal' WHERE status = 'COMPLETED';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Cleanup', 3, 1.0);
UPDATE users SET is_active = TRUE WHERE username = 'batch_user_2';
UPDATE projects SET status = 'ACTIVE' WHERE budget > 50000;
UPDATE project_tasks SET priority = 2 WHERE priority = 3;
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Refreshed' WHERE metadata_info = 'Final Review';
UPDATE project_tasks SET severity_level = 'LOW' WHERE priority = 2;
UPDATE users SET internal_code = 3 WHERE username = 'batch_user_3';
UPDATE projects SET budget = 60000 WHERE project_name = 'Beta';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '5 days' WHERE priority = 2;
UPDATE users SET phone_number = '666-6666' WHERE username = 'batch_user_3';
UPDATE projects SET version_tag = 'v4.0' WHERE project_name = 'Beta';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Archive', 1, 2.0);
UPDATE users SET role_level = 2 WHERE department = 'HR';
UPDATE projects SET status = 'COMPLETED' WHERE status = 'ACTIVE' AND budget < 30000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Archive';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Project Archival' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 0 WHERE is_completed = TRUE;
UPDATE users SET internal_code = 4 WHERE username = 'batch_user_4';
UPDATE projects SET budget = budget - 1000 WHERE budget > 40000;
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_description = 'Archive';
UPDATE users SET phone_number = '555-5555' WHERE username = 'batch_user_4';
UPDATE projects SET version_tag = 'archive_final' WHERE status = 'COMPLETED';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Final Check', 2, 1.0);
UPDATE users SET is_active = TRUE WHERE username = 'batch_user_4';
UPDATE projects SET status = 'ACTIVE' WHERE budget > 50000;
UPDATE project_tasks SET priority = 3 WHERE priority = 2;
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Active' WHERE status = 'ACTIVE';
UPDATE project_tasks SET severity_level = 'LOW' WHERE priority = 3;
UPDATE users SET internal_code = 5 WHERE username = 'batch_user_5';
UPDATE projects SET budget = 65000 WHERE project_name = 'Alpha';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '2 days' WHERE priority = 3;
UPDATE users SET phone_number = '444-4444' WHERE username = 'batch_user_5';
UPDATE projects SET version_tag = 'v5.0' WHERE status = 'ACTIVE';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Report', 1, 2.0);
UPDATE users SET role_level = 3 WHERE department = 'HR';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Beta';
UPDATE project_tasks SET is_completed = FALSE WHERE task_description = 'Report';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Report Ready' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 2 WHERE task_description = 'Report';
UPDATE users SET internal_code = 6 WHERE username = 'batch_user_6';
UPDATE projects SET budget = 80000 WHERE project_name = 'Beta';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_description = 'Report';
UPDATE users SET phone_number = '333-3333' WHERE username = 'batch_user_6';
UPDATE projects SET version_tag = 'v5.1' WHERE status = 'COMPLETED';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Log', 2, 1.0);
UPDATE users SET is_active = TRUE WHERE username = 'batch_user_6';
UPDATE projects SET status = 'ACTIVE' WHERE budget > 70000;
UPDATE project_tasks SET priority = 1 WHERE task_description = 'Log';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Active High Budget' WHERE status = 'ACTIVE';
UPDATE project_tasks SET severity_level = 'MEDIUM' WHERE priority = 1;
UPDATE users SET internal_code = 7 WHERE username = 'batch_user_7';
UPDATE projects SET budget = budget * 1.02 WHERE status = 'ACTIVE';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '1 day' WHERE priority = 1;
UPDATE users SET phone_number = '222-2222' WHERE username = 'batch_user_7';
UPDATE projects SET version_tag = 'v6.0' WHERE status = 'ACTIVE';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Done', 3, 0.5);
UPDATE users SET role_level = 4 WHERE department = 'HR';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Alpha';
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Done';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Alpha Finished' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 0 WHERE is_completed = TRUE;
UPDATE users SET internal_code = 8 WHERE username = 'batch_user_8';
UPDATE projects SET budget = 70000 WHERE project_name = 'Alpha';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_description = 'Done';
UPDATE users SET phone_number = '111-1111' WHERE username = 'batch_user_8';
UPDATE projects SET version_tag = 'v6.1' WHERE status = 'COMPLETED';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Closing', 2, 2.0);
UPDATE users SET is_active = TRUE WHERE username = 'batch_user_8';
UPDATE projects SET status = 'ACTIVE' WHERE budget > 50000;
UPDATE project_tasks SET priority = 3 WHERE task_description = 'Closing';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Ongoing' WHERE status = 'ACTIVE';
UPDATE project_tasks SET severity_level = 'LOW' WHERE priority = 3;
UPDATE users SET internal_code = 9 WHERE username = 'batch_user_9';
UPDATE projects SET budget = budget * 1.01 WHERE status = 'ACTIVE';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '1 day' WHERE priority = 3;
UPDATE users SET phone_number = '000-0000' WHERE username = 'batch_user_9';
UPDATE projects SET version_tag = 'v7.0' WHERE status = 'ACTIVE';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Final', 1, 1.0);
UPDATE users SET role_level = 5 WHERE department = 'HR';
UPDATE projects SET status = 'COMPLETED' WHERE budget < 30000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'Final';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Finalized' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 0 WHERE is_completed = TRUE;
UPDATE users SET internal_code = 10 WHERE username = 'batch_user_10';
UPDATE projects SET budget = 25000 WHERE project_name = 'Gamma';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_description = 'Final';
UPDATE users SET phone_number = '999-9999' WHERE username = 'batch_user_10';
UPDATE projects SET version_tag = 'final_v7' WHERE status = 'COMPLETED';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Exit', 3, 0.0);
UPDATE users SET is_active = TRUE WHERE username = 'batch_user_10';
UPDATE projects SET status = 'ACTIVE' WHERE budget > 50000;
UPDATE project_tasks SET priority = 3 WHERE task_description = 'Exit';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Final Exit' WHERE status = 'ACTIVE';
UPDATE project_tasks SET severity_level = 'LOW' WHERE priority = 3;
UPDATE users SET internal_code = 11 WHERE username = 'batch_user_10';
UPDATE projects SET budget = budget * 1.05 WHERE status = 'ACTIVE';
UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '1 day' WHERE priority = 3;
UPDATE users SET phone_number = '888-8888' WHERE username = 'batch_user_10';
UPDATE projects SET version_tag = 'end' WHERE status = 'ACTIVE';
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'End', 1, 0.0);
UPDATE users SET role_level = 6 WHERE department = 'HR';
UPDATE projects SET status = 'COMPLETED' WHERE budget > 80000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_description = 'End';
UPDATE users SET contract_type = 'PERM' WHERE department = 'HR';
UPDATE projects SET metadata_info = 'Mission Complete' WHERE status = 'COMPLETED';
UPDATE project_tasks SET estimated_hours = 0 WHERE is_completed = TRUE;
UPDATE users SET internal_code = 12 WHERE username = 'batch_user_10';
UPDATE projects SET budget = 100000 WHERE status = 'COMPLETED';
UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE task_description = 'End';
UPDATE users SET phone_number = '777-7777' WHERE username = 'batch_user_10';
UPDATE projects SET version_tag = 'completed' WHERE status = 'COMPLETED'