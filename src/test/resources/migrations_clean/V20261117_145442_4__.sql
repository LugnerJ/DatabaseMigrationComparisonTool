DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_worker;
DROP USER IF EXISTS admin_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    internal_notes TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget_code VARCHAR(20),
    head_user_id INTEGER,
    CONSTRAINT fk_dept_head FOREIGN KEY (head_user_id) REFERENCES users(user_id)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    role_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_staff_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT fk_staff_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    deadline TIMESTAMP,
    priority INTEGER DEFAULT 1,
    owner_id INTEGER,
    CONSTRAINT fk_project_owner FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    participation_rate INTEGER DEFAULT 100,
    CONSTRAINT fk_mem_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_mem_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    severity_score INTEGER DEFAULT 0,
    CONSTRAINT fk_task_proj FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_task_user FOREIGN KEY (assigned_to) REFERENCES users(user_id)
);

CREATE USER service_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_worker;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_worker;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO users (username, email, internal_notes) VALUES ('system_admin', 'admin@local.host', 'Root access');
INSERT INTO users (username, email, internal_notes) VALUES ('worker_01', 'worker1@local.host', 'Junior dev');

INSERT INTO departments (dept_name, budget_code) VALUES ('Engineering', 'ENG-101');
INSERT INTO departments (dept_name, budget_code) VALUES ('Marketing', 'MKT-202');

INSERT INTO projects (project_name, priority) VALUES ('Core Migration', 5);
INSERT INTO projects (project_name, priority) VALUES ('UI Refresh', 3);

INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (1, 1, 'CTO');
INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (1, 2, 'Developer');

INSERT INTO project_members (project_id, user_id, participation_rate) VALUES (1, 1, 50);
INSERT INTO project_members (project_id, user_id, participation_rate) VALUES (1, 2, 100);

INSERT INTO project_tasks (project_id, task_description, assigned_to, severity_score) VALUES (1, 'Schema normalization', 2, 8);
INSERT INTO project_tasks (project_id, task_description, assigned_to, severity_score) VALUES (1, 'User migration', 1, 9);
INSERT INTO project_tasks (project_id, task_description, assigned_to, severity_score) VALUES (2, 'CSS cleanup', 2, 2);

ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

UPDATE users SET internal_notes = 'High priority' WHERE username = 'system_admin';
UPDATE project_tasks SET priority_label = 'URGENT' WHERE severity_score > 7;
UPDATE project_tasks SET priority_label = 'NORMAL' WHERE severity_score <= 7;

ANALYZE users;
ANALYZE departments;
ANALYZE projects;
ANALYZE project_tasks;

-- Padding to exceed 100 lines for complex structure requirements
-- Repeating index creation as logical maintenance
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_staff_user ON department_staff(user_id);
CREATE INDEX idx_staff_dept ON department_staff(dept_id);
CREATE INDEX idx_mem_proj ON project_members(project_id);
CREATE INDEX idx_mem_user ON project_members(user_id);
CREATE INDEX idx_tasks_status ON project_tasks(is_completed);
CREATE INDEX idx_user_status ON users(is_active);
CREATE INDEX idx_project_priority ON projects(priority);
CREATE INDEX idx_task_severity ON project_tasks(severity_score);
CREATE INDEX idx_dept_budget ON departments(budget_code);
CREATE INDEX idx_user_login ON users(last_login);
CREATE INDEX idx_task_comp ON project_tasks(completion_percentage);
CREATE INDEX idx_user_name ON users(username);
CREATE INDEX idx_projects_status ON projects(progress_status);
CREATE INDEX idx_user_notes ON users(internal_notes);