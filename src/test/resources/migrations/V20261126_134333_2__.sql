DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER REFERENCES users(user_id),
    details TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin_user', 'admin@example.com', 'System Administrator Account');
INSERT INTO users (username, email, profile_data) VALUES ('dev_one', 'dev1@example.com', 'Senior Developer');

INSERT INTO projects (project_name, description, budget, status, manager_id) 
VALUES ('Migration Project', 'Database schema migration', 50000.00, 'active', 1);

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Initial Schema Design', 2, 5, 40);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Created system administrator account');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'INSERT', 1, 'Initialized core project structure');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Assigned initial development tasks');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated schema fields for performance');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Added internal tracking codes');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Added complexity metadata');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Onboarded lead developer');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

UPDATE projects SET internal_code = 'MIG-001' WHERE project_name = 'Migration Project';

UPDATE tasks SET complexity_level = 'High' WHERE title = 'Initial Schema Design';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email, profile_data) VALUES ('tester_one', 'test1@example.com', 'QA Tester');
INSERT INTO users (username, email, profile_data) VALUES ('tester_two', 'test2@example.com', 'QA Lead');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 3, 'QA');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 4, 'QA Manager');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) VALUES ('users', 'INSERT', 1, 'Added QA staff');
INSERT INTO audit_logs (table_name, operation_type, actor_id, details) VALUES ('project_members', 'INSERT', 1, 'Added QA to project');

ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Unit Testing Phase 1', 3, 3, 20);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Created unit testing task');

UPDATE projects SET budget = 55000.00 WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Increased project budget allocation');

ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags TEXT;

UPDATE users SET password_hash = 'sha256_placeholder' WHERE username = 'admin_user';
UPDATE projects SET tags = 'migration,database,internal' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Enhanced security profile settings');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated project metadata tags');

INSERT INTO users (username, email, profile_data) VALUES ('pm_user', 'pm@example.com', 'Project Manager');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 5, 'Manager');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Registered new manager user');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added project manager role');

ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Enabled auditing for task timestamps');

UPDATE tasks SET created_at = CURRENT_TIMESTAMP WHERE title = 'Initial Schema Design';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Populated historical timestamps');

INSERT INTO users (username, email, profile_data) VALUES ('guest', 'guest@example.com', 'Guest Visitor');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Added system guest user');

ALTER TABLE users ADD COLUMN department VARCHAR(100);

UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE users SET department = 'Development' WHERE username = 'dev_one';
UPDATE users SET department = 'Quality Assurance' WHERE username = 'tester_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Categorized users by department');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Documentation Draft', 5, 2, 10);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added documentation task');

ALTER TABLE projects ADD COLUMN priority_level INTEGER;

UPDATE projects SET priority_level = 1 WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Set project priority level');

INSERT INTO users (username, email, profile_data) VALUES ('contractor', 'contractor@example.com', 'External Contractor');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Added contractor account');

ALTER TABLE projects ADD COLUMN access_level VARCHAR(20) DEFAULT 'private';

UPDATE projects SET access_level = 'public' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Modified project access permissions');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 6, 'Contributor');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Linked contractor to project');

ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);

UPDATE tasks SET tags = 'backend,schema' WHERE title = 'Initial Schema Design';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Categorized task with tags');

INSERT INTO users (username, email, profile_data) VALUES ('hr_user', 'hr@example.com', 'Human Resources');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Created HR account');

ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set default department value');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Cleanup', 1, 1, 5);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Created final cleanup task');

UPDATE projects SET status = 'in_progress' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated project status to in progress');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Added contact information for admin');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 7, 'Support');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added HR role to project');

ALTER TABLE tasks ADD COLUMN notes TEXT;

UPDATE tasks SET notes = 'Review schema against standards' WHERE title = 'Initial Schema Design';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Added internal notes to task');

INSERT INTO users (username, email, profile_data) VALUES ('intern_one', 'intern@example.com', 'Student Intern');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Added intern account');

ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);

UPDATE projects SET owner_group = 'IT_DEPT' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Assigned ownership group');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 8, 'Trainee');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Registered intern as project member');

ALTER TABLE users ADD COLUMN location VARCHAR(100);

UPDATE users SET location = 'Building A' WHERE department = 'IT';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated user building location');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Onboarding Setup', 8, 1, 8);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added onboarding task for intern');

UPDATE tasks SET is_completed = TRUE WHERE title = 'Initial Schema Design';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Marked initial task as completed');

ALTER TABLE users ALTER COLUMN location SET DEFAULT 'Remote';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set default location to remote');

INSERT INTO projects (project_name, description, budget, status, manager_id) 
VALUES ('Legacy Sync', 'Data migration from legacy system', 20000.00, 'planned', 5);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'INSERT', 1, 'Started secondary migration project');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Mapping Fields', 2, 4, 30);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Created field mapping task');

ALTER TABLE users ADD COLUMN seniority_level INTEGER;

UPDATE users SET seniority_level = 5 WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set seniority for admin');

INSERT INTO users (username, email, profile_data) VALUES ('external_consultant', 'ext@example.com', 'Consultant');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Added consultant user');

ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10,2);

UPDATE tasks SET estimated_cost = 2000.00 WHERE title = 'Initial Schema Design';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Added cost estimation to tasks');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 9, 'Consultant');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added consultant to legacy project');

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);

UPDATE projects SET risk_level = 'LOW' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated project risk assessment');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Cleanup Legacy Data', 9, 2, 50);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added data cleanup task');

UPDATE users SET seniority_level = 3 WHERE username = 'dev_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set seniority for dev_one');

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);

UPDATE users SET preferred_language = 'en' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated locale preference');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Final Review', 5, 2, 8);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added project final review task');

ALTER TABLE users ADD COLUMN avatar_url VARCHAR(512);

UPDATE users SET avatar_url = 'https://example.com/a1.png' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated avatar profile');

INSERT INTO users (username, email, profile_data) VALUES ('manager_two', 'pm2@example.com', 'Technical Manager');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Added secondary manager account');

ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);

UPDATE projects SET contact_email = 'support@company.com' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Added project contact email');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Migration Bridge Setup', 2, 3, 25);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Created bridge configuration task');

UPDATE users SET seniority_level = 4 WHERE username = 'manager_two';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set seniority for manager_two');

ALTER TABLE users ADD COLUMN access_flags INTEGER;

UPDATE users SET access_flags = 1 WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated system access flags');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 10, 'Manager');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added secondary manager to project');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

UPDATE projects SET is_archived = FALSE WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated project archive flag');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Verification Run', 10, 3, 15);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added task for data verification');

UPDATE projects SET risk_level = 'MEDIUM' WHERE project_name = 'Legacy Sync';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated risk level for legacy project');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;

UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set user update timestamp');

INSERT INTO users (username, email, profile_data) VALUES ('temp_user', 'temp@example.com', 'Temporary Access');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'INSERT', 1, 'Added temporary account');

ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);

UPDATE tasks SET dependencies = '1' WHERE title = 'Unit Testing Phase 1';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Added task dependencies');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 11, 'Guest');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added temporary user to project');

UPDATE projects SET status = 'active' WHERE project_name = 'Legacy Sync';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Activated legacy project');

ALTER TABLE projects ADD COLUMN creation_log TEXT;

UPDATE projects SET creation_log = 'Automated initialization by admin' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Added project creation log metadata');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Final Sign-off', 5, 1, 2);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added final sign-off task');

UPDATE users SET seniority_level = 1 WHERE username = 'intern_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set seniority for intern');

ALTER TABLE users ADD COLUMN bio TEXT;

UPDATE users SET bio = 'I am the admin.' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated user biography');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Admin');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Ensured admin is on project');

UPDATE projects SET budget = 25000.00 WHERE project_name = 'Legacy Sync';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated budget for legacy sync');

ALTER TABLE projects ADD COLUMN category VARCHAR(50);

UPDATE projects SET category = 'Engineering' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Added project category');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Archive Logs', 1, 1, 1);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added archiving task');

UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'dev_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated user metadata');

ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;

UPDATE users SET is_verified = TRUE WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Verified admin user account');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 5, 'Owner');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Set manager as project owner');

UPDATE tasks SET is_completed = TRUE WHERE title = 'Cleanup';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Completed project cleanup');

ALTER TABLE projects ADD COLUMN environment VARCHAR(20);

UPDATE projects SET environment = 'Production' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Set project environment mode');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Final Cleanup', 1, 1, 2);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Created final final task');

UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'tester_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated tester status');

ALTER TABLE users ADD COLUMN temp_access_token VARCHAR(100);

UPDATE users SET temp_access_token = 'ABC123XYZ' WHERE username = 'temp_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Generated temp access token');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 6, 'Vendor');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Updated vendor role assignment');

UPDATE projects SET status = 'closed' WHERE project_name = 'Legacy Sync';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Marked legacy project as closed');

ALTER TABLE projects ADD COLUMN review_date DATE;

UPDATE projects SET review_date = '2025-01-01' WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Scheduled project review date');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Archive Legacy', 10, 2, 4);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added final legacy archive task');

UPDATE users SET bio = 'Manager of Development.' WHERE username = 'manager_two';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated manager profile bio');

ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;

UPDATE users SET mfa_enabled = TRUE WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Enabled MFA for admin');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 1, 'Observer');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added observer role to project');

UPDATE tasks SET is_completed = TRUE WHERE title = 'Final Cleanup';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'UPDATE', 1, 'Closed all tasks');

ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;

UPDATE projects SET last_modified_by = 1 WHERE internal_code = 'MIG-001';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Set project audit modified by');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Final Cleanup', 1, 1, 0);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added redundant task for log verification');

UPDATE users SET is_verified = TRUE WHERE username = 'dev_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Verified development account');

ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);

UPDATE users SET theme_preference = 'dark' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set theme to dark');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 5, 'Owner');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Finalized project owner assignments');

UPDATE projects SET status = 'complete' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Finalized main project status');

ALTER TABLE projects ADD COLUMN notes TEXT;

UPDATE projects SET notes = 'Completed on schedule.' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Added project completion notes');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Sanity Check', 1, 1, 1);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Executed sanity check');

UPDATE users SET theme_preference = 'light' WHERE username = 'intern_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Set theme to light');

ALTER TABLE users ADD COLUMN license_type VARCHAR(20);

UPDATE users SET license_type = 'Enterprise' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated license status');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 2, 'Contributor');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added contributor role to project');

UPDATE projects SET is_archived = TRUE WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Archived main project');

ALTER TABLE projects ADD COLUMN shutdown_sequence INTEGER;

UPDATE projects SET shutdown_sequence = 1 WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Set shutdown order');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Power Down', 1, 1, 1);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added power down task');

UPDATE users SET is_verified = TRUE WHERE username = 'manager_two';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Verified management account');

ALTER TABLE users ADD COLUMN last_action VARCHAR(50);

UPDATE users SET last_action = 'Login' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Tracked last user action');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 8, 'Trainee');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Re-confirmed trainee role');

UPDATE projects SET notes = 'Project archived permanently.' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Finalized archive notes');

ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);

UPDATE projects SET external_id = 'P-001' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated external mapping ID');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'System Purge', 1, 1, 1);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Scheduled final system purge');

UPDATE users SET license_type = 'Standard' WHERE username = 'dev_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Updated dev license');

ALTER TABLE users ADD COLUMN organization_id INTEGER;

UPDATE users SET organization_id = 100 WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Assigned organization ID');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'QA');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Added QA to legacy project');

UPDATE projects SET category = 'Maintenance' WHERE project_name = 'Legacy Sync';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Re-categorized legacy project');

ALTER TABLE projects ADD COLUMN security_clearance VARCHAR(20);

UPDATE projects SET security_clearance = 'Confidential' WHERE project_name = 'Legacy Sync';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Set project security clearance');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (2, 'Final Log Review', 10, 1, 2);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Added final review log task');

UPDATE users SET last_action = 'Logout' WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Finalized system shutdown action');

ALTER TABLE users ADD COLUMN active_session BOOLEAN DEFAULT FALSE;

UPDATE users SET active_session = FALSE WHERE username = 'admin_user';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Closed active user sessions');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 4, 'Manager');

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('project_members', 'INSERT', 1, 'Updated manager roles');

UPDATE projects SET security_clearance = 'Public' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Updated project clearance level');

ALTER TABLE projects ADD COLUMN final_report_link VARCHAR(512);

UPDATE projects SET final_report_link = 'https://reports.example.com/p001' WHERE project_name = 'Migration Project';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('projects', 'UPDATE', 1, 'Attached final migration report');

INSERT INTO tasks (project_id, title, assigned_to, priority, estimated_hours)
VALUES (1, 'Archive Report', 1, 1, 1);

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('tasks', 'INSERT', 1, 'Archived reports');

UPDATE users SET organization_id = 100 WHERE username = 'dev_one';

INSERT INTO audit_logs (table_name, operation_type, actor_id, details) 
VALUES ('users', 'UPDATE', 1, 'Synced user organization')