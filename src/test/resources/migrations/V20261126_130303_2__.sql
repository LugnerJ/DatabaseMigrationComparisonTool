DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES company_users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES company_users(id),
    estimated_hours INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON company_users TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE company_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE company_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_users ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE company_users ADD COLUMN years_of_experience INTEGER;
ALTER TABLE company_users ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE company_users ADD COLUMN preferred_language VARCHAR(20);

ALTER TABLE projects ADD COLUMN status_label VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES company_users(id);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES company_users(id);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Research', 'Building E', 750000.00);

INSERT INTO company_users (username, email, department_id, role) VALUES ('admin_user', 'admin@company.com', 1, 'Manager');
INSERT INTO company_users (username, email, department_id, role) VALUES ('analyst_01', 'analyst@company.com', 4, 'Analyst');

INSERT INTO projects (title, department_id, priority_level, status_label) VALUES ('System Overhaul', 1, 5, 'Active');
INSERT INTO projects (title, department_id, priority_level, status_label) VALUES ('Q4 Campaign', 2, 3, 'Planning');
INSERT INTO projects (title, department_id, priority_level, status_label) VALUES ('Audit 2024', 4, 4, 'In-Progress');
INSERT INTO projects (title, department_id, priority_level, status_label) VALUES ('Market Research', 5, 2, 'Pending');
INSERT INTO projects (title, department_id, priority_level, status_label) VALUES ('Team Building', 3, 1, 'Completed');

INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Setup DB', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Refactor code', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Design Banners', TRUE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (3, 'Collect Logs', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (4, 'Survey Users', FALSE);

COMMIT;