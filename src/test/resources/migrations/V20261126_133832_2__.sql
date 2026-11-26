DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_code VARCHAR(50),
    manager_id INTEGER REFERENCES team_members(member_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES team_members(member_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES team_members(member_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    assignment_date DATE,
    access_level VARCHAR(50)
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;

GRANT SELECT ON departments TO app_analyst;
GRANT SELECT ON team_members TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON tasks TO app_analyst;
GRANT SELECT ON task_comments TO app_analyst;
GRANT SELECT ON project_assignments TO app_analyst;

INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (2, 'Design', 'Building B', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (3, 'Marketing', 'Building C', 350000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (4, 'Human Resources', 'Building A', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget_allocation) VALUES (5, 'Operations', 'Building D', 450000.00);

INSERT INTO team_members (member_id, full_name, email, dept_id, role_title, joined_date) VALUES (101, 'Alice Smith', 'alice@company.com', 1, 'Lead Engineer', '2020-01-15');
INSERT INTO team_members (member_id, full_name, email, dept_id, role_title, joined_date) VALUES (102, 'Bob Jones', 'bob@company.com', 2, 'Senior Designer', '2021-03-22');
INSERT INTO team_members (member_id, full_name, email, dept_id, role_title, joined_date) VALUES (103, 'Charlie Brown', 'charlie@company.com', 1, 'Junior Developer', '2022-07-10');
INSERT INTO team_members (member_id, full_name, email, dept_id, role_title, joined_date) VALUES (104, 'Diana Prince', 'diana@company.com', 3, 'Marketing Manager', '2019-11-05');
INSERT INTO team_members (member_id, full_name, email, dept_id, role_title, joined_date) VALUES (105, 'Edward Norton', 'edward@company.com', 5, 'Ops Coordinator', '2023-02-01');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code, manager_id) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code, manager_id) VALUES (502, 'Brand Overhaul', '2024-02-01', '2024-06-01', 2, 'PLANNED', 104);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_code, manager_id) VALUES (503, 'Office Renovation', '2024-03-01', '2024-05-01', 3, 'COMPLETED', 105);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1001, 501, 'Setup Kubernetes Cluster', 101, '2024-02-15 17:00:00', 40);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1002, 501, 'Database Migration Strategy', 103, '2024-03-01 17:00:00', 80);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1003, 502, 'Logo Redesign', 102, '2024-04-01 17:00:00', 20);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours) VALUES (1004, 503, 'Painting Walls', 105, '2024-04-15 17:00:00', 10);

INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2001, 1001, 'Cluster setup initiated.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2002, 1001, 'Awaiting approval from DevOps.', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2003, 1002, 'Initial script testing complete.', 103);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2004, 1003, 'Drafts looking good.', 102);
INSERT INTO task_comments (comment_id, task_id, comment_text, created_by) VALUES (2005, 1004, 'Painting scheduled for weekend.', 105);

INSERT INTO project_assignments (assignment_id, project_id, member_id, assignment_date, access_level) VALUES (3001, 501, 101, '2024-01-01', 'ADMIN');
INSERT INTO project_assignments (assignment_id, project_id, member_id, assignment_date, access_level) VALUES (3002, 501, 103, '2024-01-05', 'EDITOR');
INSERT INTO project_assignments (assignment_id, project_id, member_id, assignment_date, access_level) VALUES (3003, 502, 102, '2024-02-01', 'EDITOR');
INSERT INTO project_assignments (assignment_id, project_id, member_id, assignment_date, access_level) VALUES (3004, 503, 105, '2024-03-01', 'VIEWER');
INSERT INTO project_assignments (assignment_id, project_id, member_id, assignment_date, access_level) VALUES (3005, 502, 104, '2024-02-01', 'ADMIN');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE team_members ADD COLUMN hire_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;