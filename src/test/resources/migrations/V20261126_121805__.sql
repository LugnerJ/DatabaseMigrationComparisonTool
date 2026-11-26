DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary_grade INTEGER,
    hire_date DATE,
    phone_number VARCHAR(50),
    address_line1 TEXT,
    address_line2 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES user_profiles(id),
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    is_flagged BOOLEAN DEFAULT FALSE,
    notes TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON user_profiles TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget) VALUES ('HR', 'Building C', 100000.00);

INSERT INTO user_profiles (username, full_name, email, department_id, salary_grade) VALUES ('john_doe', 'John Doe', 'john@example.com', 1, 5);
INSERT INTO user_profiles (username, full_name, email, department_id, salary_grade) VALUES ('jane_smith', 'Jane Smith', 'jane@example.com', 1, 6);

INSERT INTO projects (project_code, project_name, status, priority, manager_id) VALUES ('PRJ-001', 'Data Migration', 'In Progress', 1, 1);
INSERT INTO projects (project_code, project_name, status, priority, manager_id) VALUES ('PRJ-002', 'Marketing Campaign', 'Planning', 2, 2);

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, completion_percentage) VALUES (1, 'Setup Database', 'Install PG16', 1, 100);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, completion_percentage) VALUES (1, 'Configure Schema', 'Run migrations', 2, 50);

ALTER TABLE user_profiles ALTER COLUMN full_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(500);

CREATE INDEX idx_user_username ON user_profiles(username);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_department_id ON user_profiles(department_id);

COMMENT ON TABLE departments IS 'Stores organizational units';
COMMENT ON TABLE user_profiles IS 'Employee directory and profile data';
COMMENT ON TABLE projects IS 'Active and historical projects';
COMMENT ON TABLE project_tasks IS 'Granular tasks assigned to users';
COMMENT ON TABLE project_members IS 'Link table for team composition';

ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(id);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);