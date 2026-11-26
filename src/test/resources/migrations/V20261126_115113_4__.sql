DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    dept_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    table_name VARCHAR(100),
    user_performed VARCHAR(50),
    timestamp_val TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);

INSERT INTO users_profiles (username, email, full_name, dept_id) VALUES ('alice_dev', 'alice@company.com', 'Alice Smith', 1);
INSERT INTO users_profiles (username, email, full_name, dept_id) VALUES ('bob_mgr', 'bob@company.com', 'Bob Jones', 1);
INSERT INTO users_profiles (username, email, full_name, dept_id) VALUES ('charlie_hr', 'charlie@company.com', 'Charlie Brown', 2);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2023-01-01', '2024-01-01', 2, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('New Website', '2023-06-01', '2023-12-31', 2, 'Planned');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Project Manager');

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, due_date) VALUES (1, 1, 'Refactor Database', 1, '2023-12-01 17:00:00+00');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority, due_date) VALUES (1, 1, 'Update API Docs', 2, '2023-12-15 17:00:00+00');

INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('CREATE', 'departments', 'admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('CREATE', 'users_profiles', 'admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('CREATE', 'projects', 'admin');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'MKT-01' WHERE name = 'Marketing';

ALTER TABLE users_profiles ALTER COLUMN full_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(1000);

-- Extended dummy cleanup/verification simulation
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('ALTER', 'departments', 'admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('ALTER', 'users_profiles', 'admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('ALTER', 'projects', 'admin');
INSERT INTO audit_logs (action_type, table_name, user_performed) VALUES ('ALTER', 'project_tasks', 'admin');

COMMENT ON TABLE departments IS 'Stores organizational unit data';
COMMENT ON TABLE users_profiles IS 'Stores employee identities';
COMMENT ON TABLE projects IS 'Stores active work streams';
COMMENT ON TABLE project_members IS 'Joins users to their respective projects';
COMMENT ON TABLE project_tasks IS 'Granular task management';
COMMENT ON TABLE audit_logs IS 'System activity history';

ALTER TABLE project_members RENAME COLUMN assigned_at TO enrollment_date;
ALTER TABLE audit_logs RENAME COLUMN timestamp_val TO occurred_at;