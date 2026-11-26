DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department VARCHAR(100),
    employee_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_system(user_id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    version_number INTEGER DEFAULT 1,
    is_internal BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    department_code VARCHAR(10)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    complexity_score INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    tag_list TEXT,
    notes TEXT,
    review_status VARCHAR(50) DEFAULT 'pending',
    is_urgent BOOLEAN DEFAULT FALSE,
    milestone_id INTEGER,
    parent_task_id INTEGER,
    sequence_order INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100,
    assigned_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(50),
    billing_rate NUMERIC(12, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users_system TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;

INSERT INTO users_system (username, email, department, employee_grade) VALUES ('admin_user', 'admin@corp.com', 'IT', 5);
INSERT INTO projects (title, description, budget, status) VALUES ('Migration Alpha', 'Database Migration Task', 50000.00, 'active');
INSERT INTO tasks (project_id, task_name, status) VALUES (1, 'Initial Schema Build', 'in_progress');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS hire_date DATE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS salary_level INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS storage_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_list TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_modified_by INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS work_category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS log_entry TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS workstation_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS overtime_approved BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS skill_set_required TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS performance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS vacation_eligible BOOLEAN;

INSERT INTO users_system (username, email, department, employee_grade, phone_number, office_location, manager_id, hire_date, salary_level, blood_type, certification_level) VALUES ('dev_user_01', 'dev01@corp.com', 'ENG', 3, '555-0101', 'Floor 2', 1, '2023-01-01', 3, 'O+', 'Gold');
INSERT INTO users_system (username, email, department, employee_grade, phone_number, office_location, manager_id, hire_date, salary_level, blood_type, certification_level) VALUES ('dev_user_02', 'dev02@corp.com', 'ENG', 3, '555-0102', 'Floor 2', 1, '2023-02-01', 3, 'A-', 'Silver');
INSERT INTO users_system (username, email, department, employee_grade, phone_number, office_location, manager_id, hire_date, salary_level, blood_type, certification_level) VALUES ('hr_admin', 'hr@corp.com', 'HR', 4, '555-9999', 'Floor 1', 1, '2020-05-20', 4, 'B+', 'Platinum');

UPDATE projects SET client_name = 'Global Tech', total_milestones = 10, encryption_enabled = TRUE WHERE project_id = 1;
UPDATE tasks SET work_category = 'Backend', quality_rating = 5 WHERE task_name = 'Initial Schema Build';
INSERT INTO tasks (project_id, task_name, assigned_user_id, status, work_category, quality_rating) VALUES (1, 'Secondary Schema Build', 2, 'todo', 'Frontend', 4);
INSERT INTO tasks (project_id, task_name, assigned_user_id, status, work_category, quality_rating) VALUES (1, 'Documentation', 3, 'todo', 'Doc', 5);
UPDATE project_assignments SET security_clearance = 'Level 1', performance_score = 90, vacation_eligible = TRUE WHERE assignment_id = 1;
INSERT INTO project_assignments (project_id, user_id, role_name, security_clearance, performance_score, vacation_eligible) VALUES (1, 2, 'Developer', 'Level 2', 85, TRUE);
INSERT INTO project_assignments (project_id, user_id, role_name, security_clearance, performance_score, vacation_eligible) VALUES (1, 3, 'Consultant', 'Level 3', 95, FALSE);
UPDATE users_system SET login_count = 1 WHERE username = 'admin_user';
UPDATE projects SET status = 'in_progress' WHERE title = 'Migration Alpha';
UPDATE tasks SET status = 'completed' WHERE task_name = 'Initial Schema Build';
INSERT INTO users_system (username, email, department) VALUES ('ghost_user', 'ghost@corp.com', 'NONE');
UPDATE users_system SET is_active = FALSE WHERE username = 'ghost_user';
INSERT INTO projects (title, status) VALUES ('Archived Project', 'archived');
UPDATE projects SET status = 'complete' WHERE title = 'Archived Project';
INSERT INTO tasks (task_name, status) VALUES ('Orphan Task', 'todo');
UPDATE tasks SET status = 'cancelled' WHERE task_name = 'Orphan Task';
ALTER TABLE users_system ALTER COLUMN employee_grade SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 2;
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 50;
ALTER TABLE users_system ALTER COLUMN last_login TYPE TIMESTAMP;
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN task_name TYPE VARCHAR(300);
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(150);
ALTER TABLE users_system ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL