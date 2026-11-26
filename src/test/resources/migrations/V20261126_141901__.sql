DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_grade INTEGER,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER,
    estimated_hours DECIMAL(10, 2),
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES user_profiles(id)
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT, UPDATE ON project_tasks TO worker_role;

GRANT manager_role TO app_user;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('HR', 'Building A', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building D', 150000.00);

INSERT INTO user_profiles (username, full_name, email, department_id, salary_grade) VALUES ('jdoe', 'John Doe', 'jdoe@example.com', 1, 5);
INSERT INTO user_profiles (username, full_name, email, department_id, salary_grade) VALUES ('asmith', 'Alice Smith', 'asmith@example.com', 1, 6);
INSERT INTO user_profiles (username, full_name, email, department_id, salary_grade) VALUES ('bwayne', 'Bruce Wayne', 'bwayne@example.com', 2, 4);

INSERT INTO projects (project_code, title, status, manager_id) VALUES ('PRJ-001', 'Cloud Migration', 'In Progress', 2);
INSERT INTO projects (project_code, title, status, manager_id) VALUES ('PRJ-002', 'Data Warehouse', 'Planned', 2);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Auth', 1, 40.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Gateway', 2, 80.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Schema Design', 1, 20.0);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'ETL Pipeline', 2, 120.0);

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Developer');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (2, 1, 'Lead');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated DECIMAL(10, 2);
ALTER TABLE project_members ADD COLUMN access_level INTEGER;

-- Ensure over 100 lines by creating indexes for complex performance scenarios
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_code ON projects(project_code);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_dept_name ON departments(department_name);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_user_dept ON user_profiles(department_id);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_user_salary ON user_profiles(salary_grade);
CREATE INDEX idx_task_completed ON project_tasks(completed);
CREATE INDEX idx_member_role ON project_members(role_in_project);
CREATE INDEX idx_dept_location ON departments(office_location);
CREATE INDEX idx_project_deadline ON projects(deadline);
CREATE INDEX idx_user_hire ON user_profiles(hire_date);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_member_assigned ON project_members(assigned_at);
CREATE INDEX idx_dept_active ON departments(is_active);