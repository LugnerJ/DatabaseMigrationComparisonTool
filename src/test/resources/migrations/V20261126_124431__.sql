DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    internal_code VARCHAR(50) UNIQUE NOT NULL,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    full_name VARCHAR(255),
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_score INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_profiles(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO company_departments (name, internal_code, budget_allocation) VALUES ('Engineering', 'ENG-001', 500000.00);
INSERT INTO company_departments (name, internal_code, budget_allocation) VALUES ('Marketing', 'MKT-001', 250000.00);
INSERT INTO company_departments (name, internal_code, budget_allocation) VALUES ('Sales', 'SLS-001', 300000.00);
INSERT INTO company_departments (name, internal_code, budget_allocation) VALUES ('HR', 'HR-001', 100000.00);
INSERT INTO company_departments (name, internal_code, budget_allocation) VALUES ('Operations', 'OPS-001', 400000.00);
INSERT INTO users_profiles (username, email, department_id, full_name) VALUES ('admin_user', 'admin@example.com', 1, 'Admin User');
INSERT INTO users_profiles (username, email, department_id, full_name) VALUES ('marketing_lead', 'marketing@example.com', 2, 'Lead Marketer');
INSERT INTO projects (title, start_date, manager_id, status, priority_score) VALUES ('Alpha Project', '2023-01-01', 1, 'active', 10);
INSERT INTO projects (title, start_date, manager_id, status, priority_score) VALUES ('Beta Project', '2023-02-01', 2, 'active', 8);
INSERT INTO projects (title, start_date, manager_id, status, priority_score) VALUES ('Gamma Project', '2023-03-01', 1, 'planned', 5);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, completion_percentage) VALUES (1, 'Setup DB', 'Initialize main database schema', 1, 100);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, completion_percentage) VALUES (1, 'Design UI', 'Create wireframes for dashboard', 1, 50);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, completion_percentage) VALUES (2, 'Campaign Launch', 'Launch social media ad', 2, 20);
GRANT SELECT, INSERT, UPDATE ON company_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_admin;
GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN internal_rank VARCHAR(20) DEFAULT 'Junior';
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10) DEFAULT 'GLOBAL';
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
INSERT INTO project_members (project_id, user_id, assigned_role) SELECT p.project_id, u.user_id, 'Lead' FROM projects p, users_profiles u WHERE p.manager_id = u.user_id;
UPDATE users_profiles SET role_level = 5 WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_id = 1;
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Resource Planning', 'Allocate budget for upcoming year');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Goal Setting', 'Define OKRs for Q4');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Review Process', 'Audit current workflows');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Training', 'Onboard new team members');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Compliance', 'Check legal regulations');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Stakeholder meeting', 'Sync with directors');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Vendor selection', 'Choose new software');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Finalize contract', 'Draft agreements');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Public relations', 'Prepare press release');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Technical debt', 'Refactor backend services');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Security patch', 'Update system packages');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Performance test', 'Load test critical APIs');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Documentation', 'Update API wiki');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Integration', 'Sync with third-party apps');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Quality assurance', 'Perform regression tests');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'User testing', 'Gather feedback');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Launch prep', 'Deploy to stage environment');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Post-launch review', 'Monitor production logs');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Maintenance', 'Plan future support');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Decommission', 'Archive old data');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Feedback survey', 'Send to users');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Budget audit', 'Verify spending');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Report generation', 'Create executive summary');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Strategy session', 'Plan next cycle');
INSERT INTO project_tasks (project_id, task_name, description) VALUES (3, 'Retrospective', 'Discuss successes and failures');
UPDATE projects SET priority_score = priority_score + 1 WHERE status = 'planned';
UPDATE company_departments SET budget_allocation = budget_allocation * 1.05 WHERE is_active = TRUE;
UPDATE users_profiles SET internal_rank = 'Senior' WHERE role_level > 3;
UPDATE project_tasks SET estimated_hours = 40 WHERE completion_percentage < 50;
UPDATE project_tasks SET completion_percentage = 100 WHERE task_name LIKE '%completed%';
COMMIT;