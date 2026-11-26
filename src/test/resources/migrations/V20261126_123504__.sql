DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_users;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    role VARCHAR(50),
    hired_date DATE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES company_users(user_id),
    deadline DATE,
    priority_level INTEGER,
    budget NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES company_users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES company_users(user_id),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON company_users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_users TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG-001', TRUE, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Product', 'PRD-002', TRUE, CURRENT_TIMESTAMP);

INSERT INTO company_users VALUES (1, 'alice_dev', 'alice@example.com', 1, 'Developer', '2022-01-10', 5);
INSERT INTO company_users VALUES (2, 'bob_mgr', 'bob@example.com', 1, 'Manager', '2020-05-15', 8);

INSERT INTO projects VALUES (101, 'Migration Engine', 2, '2025-12-31', 1, 50000.00);
INSERT INTO projects VALUES (102, 'Data Pipeline', 2, '2026-06-30', 2, 75000.00);

INSERT INTO project_members VALUES (1, 101, 1, '2023-01-01', 'Lead Backend');
INSERT INTO project_members VALUES (2, 102, 1, '2023-02-01', 'Full Stack');

INSERT INTO project_tasks VALUES (1001, 101, 'Setup DB schemas', 1, 'Completed', 20);
INSERT INTO project_tasks VALUES (1002, 101, 'Write Migrations', 1, 'In-Progress', 40);
INSERT INTO project_tasks VALUES (1003, 102, 'Integrate APIs', 1, 'Pending', 100);

ALTER TABLE company_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE company_users ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE company_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE company_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE company_users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_major INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_minor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN tech_stack_list TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_notes TEXT;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);

INSERT INTO departments VALUES (3, 'HR', 'HR-003', TRUE, CURRENT_TIMESTAMP, 'New York', NULL, 'CC-001', 1, 'A1');
INSERT INTO departments VALUES (4, 'Finance', 'FIN-004', TRUE, CURRENT_TIMESTAMP, 'London', NULL, 'CC-002', 2, 'B2');
INSERT INTO departments VALUES (5, 'Sales', 'SLS-005', TRUE, CURRENT_TIMESTAMP, 'Tokyo', NULL, 'CC-003', 3, 'C3');

INSERT INTO company_users (user_id, username, email, dept_id, role, hired_date, salary_grade, middle_name, home_phone, emergency_contact, office_location, security_clearance) 
VALUES (3, 'charlie_hr', 'hr@example.com', 3, 'Admin', '2021-03-03', 4, 'J', '555-0101', 'Mom', 'NYC-HQ', 'Level1');
INSERT INTO company_users (user_id, username, email, dept_id, role, hired_date, salary_grade, middle_name, home_phone, emergency_contact, office_location, security_clearance) 
VALUES (4, 'diana_finance', 'fin@example.com', 4, 'Analyst', '2020-11-11', 6, 'K', '555-0202', 'Dad', 'LDN-HQ', 'Level2');

INSERT INTO projects (project_id, project_name, owner_id, deadline, priority_level, budget, version_major, version_minor, internal_notes, repository_url, tech_stack_list)
VALUES (103, 'Employee Portal', 3, '2025-01-01', 3, 20000.00, 2, 1, 'Internal HR tool', 'github.com/hr-portal', 'React, Node');
INSERT INTO projects (project_id, project_name, owner_id, deadline, priority_level, budget, version_major, version_minor, internal_notes, repository_url, tech_stack_list)
VALUES (104, 'Tax Compliance', 4, '2025-05-05', 1, 99000.00, 1, 5, 'Highly confidential', 'gitlab.com/tax-sync', 'Python, Spark');

UPDATE project_tasks SET quality_score = 90, review_notes = 'Excellent' WHERE task_id = 1001;
UPDATE project_tasks SET quality_score = 85, review_notes = 'Good progress' WHERE task_id = 1002;
UPDATE project_tasks SET quality_score = 70, review_notes = 'Needs refactor' WHERE task_id = 1003;

UPDATE company_users SET security_clearance = 'Secret' WHERE username = 'alice_dev';
UPDATE company_users SET security_clearance = 'TopSecret' WHERE username = 'bob_mgr';

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_overlap BOOLEAN;
ALTER TABLE project_members ADD COLUMN has_security_badge BOOLEAN;
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE project_members ADD COLUMN work_from_home BOOLEAN;

UPDATE project_members SET hours_allocated = 40, vacation_overlap = FALSE, has_security_badge = TRUE, manager_approval = TRUE, work_from_home = TRUE WHERE member_id = 1;
UPDATE project_members SET hours_allocated = 20, vacation_overlap = TRUE, has_security_badge = TRUE, manager_approval = TRUE, work_from_home = FALSE WHERE member_id = 2;