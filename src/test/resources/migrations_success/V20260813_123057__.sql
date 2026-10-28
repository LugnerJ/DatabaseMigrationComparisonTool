DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    role VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    manager_id INT REFERENCES team_members(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    estimated_hours INT,
    priority INT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES team_members(id),
    task_name TEXT NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO team_members (department_id, full_name, email, role) VALUES (1, 'Alice Smith', 'alice@company.com', 'Lead Developer');
INSERT INTO team_members (department_id, full_name, email, role) VALUES (1, 'Bob Jones', 'bob@company.com', 'Junior Developer');
INSERT INTO projects (manager_id, title, status, start_date, estimated_hours, priority) VALUES (1, 'Database Migration', 'In Progress', '2023-10-01', 120, 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description) VALUES (1, 2, 'Schema Design', 'Create core tables');
INSERT INTO project_tasks (project_id, assigned_to, task_name, description) VALUES (1, 2, 'Index Optimization', 'Tune performance');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE team_members ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE team_members ALTER COLUMN role SET DEFAULT 'General Staff';
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
INSERT INTO team_members (department_id, full_name, email, role, hire_date) VALUES (2, 'Charlie Day', 'charlie@company.com', 'Manager', '2022-01-15');
UPDATE projects SET progress_percentage = 25 WHERE id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE id = 1;
UPDATE departments SET office_location = 'Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Building B' WHERE id = 2;
INSERT INTO projects (manager_id, title, status, start_date, estimated_hours, priority) VALUES (3, 'Campaign Q4', 'Planning', '2023-11-01', 80, 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, complexity_score) VALUES (2, 3, 'Ads Setup', 'Google Ads', 3);
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, complexity_score) VALUES (1, 1, 'Code Review', 'Peer review', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, complexity_score) VALUES (1, 2, 'Unit Testing', 'Write mocks', 4);
INSERT INTO project_tasks (project_id, assigned_to, task_name, description, complexity_score) VALUES (2, 3, 'Budget Allocation', 'Define spending', 1);
UPDATE projects SET last_updated_by = 'System Admin';
ALTER TABLE team_members ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_code CHAR(5);
UPDATE departments SET department_code = 'ENG01' WHERE id = 1;
UPDATE departments SET department_code = 'MKT01' WHERE id = 2;
INSERT INTO team_members (department_id, full_name, email, role, hire_date, phone_number) VALUES (1, 'Dave Wilson', 'dave@company.com', 'Senior Developer', '2021-05-20', '555-0101');
ALTER TABLE projects RENAME TO project_records;
ALTER TABLE project_tasks RENAME TO task_items;
ALTER TABLE team_members RENAME TO staff_registry;
ALTER TABLE departments RENAME TO corporate_departments;
ALTER TABLE staff_registry RENAME COLUMN full_name TO member_name;
ALTER TABLE corporate_departments RENAME COLUMN name TO dept_name;
ALTER TABLE task_items RENAME COLUMN task_name TO item_title;
ALTER TABLE project_records RENAME COLUMN title TO project_name;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
ALTER TABLE staff_registry ALTER COLUMN member_name SET NOT NULL;
ALTER TABLE task_items ALTER COLUMN item_title SET NOT NULL;
ALTER TABLE corporate_departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_records ALTER COLUMN project_name SET NOT NULL;
INSERT INTO task_items (project_id, assigned_to, item_title, description, complexity_score) VALUES (1, 4, 'CI/CD Pipeline', 'Jenkins', 8);
UPDATE project_records SET progress_percentage = 40 WHERE id = 1;
UPDATE task_items SET is_completed = TRUE WHERE id = 1;
ALTER TABLE project_records ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE task_items ADD COLUMN feedback_notes TEXT;
UPDATE task_items SET feedback_notes = 'Solid work' WHERE id = 1;
UPDATE task_items SET feedback_notes = 'Needs more tests' WHERE id = 2;
INSERT INTO staff_registry (department_id, member_name, email, role) VALUES (1, 'Eve Adams', 'eve@company.com', 'QA Engineer');
UPDATE project_records SET budget_estimate = 15000.00 WHERE id = 1;
UPDATE project_records SET budget_estimate = 5000.00 WHERE id = 2;
ALTER TABLE corporate_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_items ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_records ALTER COLUMN progress_percentage SET DEFAULT 0;
ALTER TABLE staff_registry ADD COLUMN skill_level INT DEFAULT 1;
UPDATE staff_registry SET skill_level = 5 WHERE id = 1;
UPDATE staff_registry SET skill_level = 3 WHERE id = 2;
UPDATE staff_registry SET skill_level = 4 WHERE id = 3;
UPDATE staff_registry SET skill_level = 2 WHERE id = 4;
UPDATE staff_registry SET skill_level = 3 WHERE id = 5;
ALTER TABLE task_items ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_records ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE staff_registry ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_items ADD COLUMN estimated_cost NUMERIC(10,2);
UPDATE task_items SET estimated_cost = 1000.00 WHERE id = 1;
UPDATE task_items SET estimated_cost = 500.00 WHERE id = 2;
UPDATE task_items SET estimated_cost = 200.00 WHERE id = 3;
UPDATE task_items SET estimated_cost = 800.00 WHERE id = 4;
UPDATE task_items SET estimated_cost = 300.00 WHERE id = 5;
ALTER TABLE project_records ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE staff_registry ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE corporate_departments ADD COLUMN manager_name VARCHAR(255);
UPDATE corporate_departments SET manager_name = 'Alice Smith' WHERE id = 1;
UPDATE corporate_departments SET manager_name = 'Charlie Day' WHERE id = 2;
ALTER TABLE project_records RENAME TO active_projects;
ALTER TABLE task_items RENAME TO daily_tasks;
ALTER TABLE staff_registry RENAME TO employee_list;
ALTER TABLE corporate_departments RENAME TO org_units;
ALTER TABLE org_units ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_list ALTER COLUMN member_name SET NOT NULL;
ALTER TABLE daily_tasks ALTER COLUMN item_title SET NOT NULL;
ALTER TABLE active_projects ALTER COLUMN project_name SET NOT NULL;