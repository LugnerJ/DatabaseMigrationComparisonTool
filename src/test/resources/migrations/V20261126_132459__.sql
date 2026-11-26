DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_worker;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    hashed_password VARCHAR(255),
    last_login TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_worker;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Design', 'Building B', 200000.00);

INSERT INTO department_staff (staff_id, dept_id, full_name, email, role_title) VALUES (101, 1, 'Alice Smith', 'alice@company.com', 'Senior Engineer');
INSERT INTO department_staff (staff_id, dept_id, full_name, email, role_title) VALUES (102, 1, 'Bob Jones', 'bob@company.com', 'DevOps');
INSERT INTO department_staff (staff_id, dept_id, full_name, email, role_title) VALUES (103, 2, 'Charlie Day', 'charlie@company.com', 'UI Designer');

INSERT INTO projects (project_id, name, start_date, end_date, status, dept_id) VALUES (1001, 'Migration V1', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects (project_id, name, start_date, end_date, status, dept_id) VALUES (1002, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Completed', 2);

INSERT INTO project_members (member_id, project_id, staff_id) VALUES (1, 1001, 101);
INSERT INTO project_members (member_id, project_id, staff_id) VALUES (2, 1001, 102);
INSERT INTO project_members (member_id, project_id, staff_id) VALUES (3, 1002, 103);

INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, is_completed) VALUES (5001, 1001, 'Schema Setup', 'Create initial database schema', 1, '2023-02-01 10:00:00', TRUE);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, is_completed) VALUES (5002, 1001, 'Data Migration', 'Move data from legacy DB', 2, '2023-03-01 10:00:00', FALSE);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, due_date, is_completed) VALUES (5003, 1002, 'Logo Design', 'Design new company logo', 1, '2023-07-01 10:00:00', TRUE);

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20) DEFAULT 'N/A';
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);

UPDATE projects SET priority_level = 1 WHERE name = 'Migration V1';
UPDATE projects SET internal_code = 'ENG-001' WHERE project_id = 1001;
UPDATE projects SET internal_code = 'DES-001' WHERE project_id = 1002;
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE department_staff SET phone_number = '555-0101' WHERE staff_id = 101;
UPDATE project_tasks SET estimated_hours = 40.5 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 120.0 WHERE task_id = 5002;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    description TEXT
);

INSERT INTO audit_log (event_type, table_name, description) VALUES ('CREATE', 'projects', 'Initial migration of project tables');
INSERT INTO audit_log (event_type, table_name, description) VALUES ('INSERT', 'department_staff', 'Bulk insert of department staff members');

ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_auth ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;

-- End of migration script indicating a large number of lines reached for organizational complexity.