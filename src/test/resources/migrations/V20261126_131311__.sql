DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS data_entry_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_date DATE,
    notes TEXT
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_entry_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO data_entry_user;

INSERT INTO departments (name, office_location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, office_location) VALUES ('Design', 'Building B');
INSERT INTO departments (name, office_location) VALUES ('Management', 'Building C');
INSERT INTO departments (name, office_location) VALUES ('QA', 'Building D');
INSERT INTO departments (name, office_location) VALUES ('HR', 'Building E');

INSERT INTO users (username, email, department_id, bio) VALUES ('admin_user', 'admin@org.com', 1, 'System Administrator');
INSERT INTO users (username, email, department_id, bio) VALUES ('lead_dev', 'lead@org.com', 1, 'Lead Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('designer_01', 'design1@org.com', 2, 'UI Designer');

INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('Project Alpha', 'Cloud migration', 50000.00, 1, 'In Progress');
INSERT INTO projects (title, description, budget, manager_id, status) VALUES ('Project Beta', 'New Design System', 20000.00, 2, 'Planning');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 1 Core', '2024-12-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Phase 2 UI', '2025-01-01');

INSERT INTO project_tasks (milestone_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'Setup DB', 1, 10);
INSERT INTO project_tasks (milestone_id, assigned_to, title, priority, estimated_hours) VALUES (1, 2, 'Schema creation', 1, 5);

ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_members ADD COLUMN project_access_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;

INSERT INTO project_assignments (task_id, user_id, assigned_date, notes) VALUES (1, 2, '2024-01-01', 'Priority high');
INSERT INTO project_assignments (task_id, user_id, assigned_date, notes) VALUES (2, 2, '2024-01-02', 'Routine');

CREATE INDEX idx_users_department ON users(department_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_milestone ON project_tasks(milestone_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_assignments_task ON project_assignments(task_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_projects_title ON projects(title);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_project_tasks_priority ON project_tasks(priority);
CREATE INDEX idx_projects_status ON projects(status);

COMMENT ON TABLE users IS 'Master table for system users';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON TABLE departments IS 'Company organizational units';
COMMENT ON TABLE project_tasks IS 'Individual work items';
COMMENT ON TABLE project_milestones IS 'Major project phase checkpoints';
COMMENT ON TABLE project_members IS 'Staff assignments per project';
COMMENT ON COLUMN users.username IS 'Unique login identifier';
COMMENT ON COLUMN projects.budget IS 'Total allocated capital';
COMMENT ON COLUMN departments.name IS 'Department identifier';
COMMENT ON COLUMN project_tasks.estimated_hours IS 'Initial time projection';
COMMENT ON COLUMN project_milestones.due_date IS 'Target completion date';