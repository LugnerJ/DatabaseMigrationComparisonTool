DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    department VARCHAR(50),
    salary_level INT,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    theme_preference VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_rank INT,
    client_name VARCHAR(200),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT ON employees TO junior_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_service INT;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN security_question VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN termination_date DATE;
ALTER TABLE project_assignments ADD COLUMN office_location VARCHAR(100);
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (1, 'Admin', 'User', 'admin@corp.com', 'IT', 10, 'ADM-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (2, 'John', 'Doe', 'john.doe@corp.com', 'Dev', 5, 'DEV-102');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'Active', 50000.00);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Initial Setup', 'Pending', 1);
INSERT INTO user_profiles (employee_id, bio) VALUES (2, 'Senior Developer working on system migrations.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting phase one.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Architect');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (3, 'Jane', 'Smith', 'jane.smith@corp.com', 'HR', 4, 'HR-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (4, 'Bob', 'Builder', 'bob.b@corp.com', 'Dev', 3, 'DEV-103');
INSERT INTO projects (project_name, status, budget) VALUES ('Upgrade Beta', 'Planning', 25000.00);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Database Schema', 'Open', 2);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Index Optimization', 'Open', 2);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 4, 'Junior Dev');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 4, 'Indexing requested.');
INSERT INTO user_profiles (employee_id, bio) VALUES (3, 'HR Manager.');
INSERT INTO user_profiles (employee_id, bio) VALUES (4, 'Junior Developer.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (5, 'Alice', 'Wonder', 'alice.w@corp.com', 'Finance', 6, 'FIN-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (6, 'Charlie', 'Day', 'charlie.d@corp.com', 'Dev', 2, 'DEV-104');
INSERT INTO projects (project_name, status, budget) VALUES ('Cloud Shift', 'Active', 100000.00);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Firewall Config', 'In Progress', 3);
INSERT INTO project_tasks (title, status, project_id) VALUES ('IAM Setup', 'In Progress', 3);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Audit Logging', 'Pending', 3);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 6, 'Junior Dev');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 2, 'Consultant');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 6, 'Almost done.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 2, 'Need approval.');
INSERT INTO user_profiles (employee_id, bio) VALUES (5, 'Financial Analyst.');
INSERT INTO user_profiles (employee_id, bio) VALUES (6, 'Apprentice.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (7, 'Dave', 'Brown', 'dave.b@corp.com', 'Ops', 5, 'OPS-101');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (8, 'Eve', 'White', 'eve.w@corp.com', 'Ops', 5, 'OPS-102');
INSERT INTO projects (project_name, status, budget) VALUES ('Security Audit', 'Active', 15000.00);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Log Review', 'Open', 4);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Credential Rotation', 'Open', 4);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 7, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 8, 'Analyst');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 7, 'Reviewing logs.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 8, 'Starting rotation.');
INSERT INTO user_profiles (employee_id, bio) VALUES (7, 'Operations Specialist.');
INSERT INTO user_profiles (employee_id, bio) VALUES (8, 'Operations Specialist.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (9, 'Frank', 'Black', 'frank.b@corp.com', 'Sales', 4, 'SAL-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (10, 'Grace', 'Green', 'grace.g@corp.com', 'Sales', 4, 'SAL-002');
INSERT INTO projects (project_name, status, budget) VALUES ('Global Expansion', 'Pending', 500000.00);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Market Analysis', 'Planned', 5);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Budget Planning', 'Planned', 5);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 9, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 10, 'Lead');
INSERT INTO user_profiles (employee_id, bio) VALUES (9, 'Regional Lead.');
INSERT INTO user_profiles (employee_id, bio) VALUES (10, 'Sales Rep.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (11, 'Hank', 'Hill', 'hank.h@corp.com', 'Mgmt', 9, 'MGT-001');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (12, 'Ivy', 'Jones', 'ivy.j@corp.com', 'Mgmt', 9, 'MGT-002');
INSERT INTO user_profiles (employee_id, bio) VALUES (11, 'Executive.');
INSERT INTO user_profiles (employee_id, bio) VALUES (12, 'Executive.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 9, 'Data gathering.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 10, 'Refining.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 11, 'Supervisor');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 12, 'Supervisor');
INSERT INTO project_tasks (title, status, project_id) VALUES ('Strategy Doc', 'Draft', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 11, 'Need more detail.');
INSERT INTO user_profiles (employee_id, bio) VALUES (1, 'Admin account.');
INSERT INTO projects (project_name, status, budget) VALUES ('Archive System', 'Closed', 1000.00);
INSERT INTO project_tasks (title, status, project_id) VALUES ('Move Data', 'Finished', 6);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (10, 1, 'Data moved.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (6, 1, 'Admin');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (13, 'Jack', 'King', 'jack.k@corp.com', 'Tech', 3, 'TEC-001');
INSERT INTO user_profiles (employee_id, bio) VALUES (13, 'Tech Support.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 13, 'Support');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 13, 'Ticket created.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (14, 'Kelly', 'Lane', 'kelly.l@corp.com', 'Dev', 4, 'DEV-105');
INSERT INTO user_profiles (employee_id, bio) VALUES (14, 'Dev Support.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 14, 'Helper');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 14, 'Checking.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (15, 'Liam', 'Moon', 'liam.m@corp.com', 'Ops', 3, 'OPS-103');
INSERT INTO user_profiles (employee_id, bio) VALUES (15, 'Junior Ops.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (4, 15, 'Junior');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 15, 'Ack.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (16, 'Mia', 'Niles', 'mia.n@corp.com', 'Dev', 5, 'DEV-106');
INSERT INTO user_profiles (employee_id, bio) VALUES (16, 'Dev Lead.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 16, 'Lead');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 16, 'Approved.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (17, 'Noah', 'Orion', 'noah.o@corp.com', 'Sales', 3, 'SAL-003');
INSERT INTO user_profiles (employee_id, bio) VALUES (17, 'Junior Sales.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 17, 'Associate');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 17, 'Working.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (18, 'Olivia', 'Pace', 'olivia.p@corp.com', 'Mgmt', 10, 'MGT-003');
INSERT INTO user_profiles (employee_id, bio) VALUES (18, 'Director.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (5, 18, 'Stakeholder');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 18, 'Looks good.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (19, 'Paul', 'Quinn', 'paul.q@corp.com', 'Tech', 4, 'TEC-002');
INSERT INTO user_profiles (employee_id, bio) VALUES (19, 'Tech Lead.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 19, 'Engineer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 19, 'Fixed.');
INSERT INTO employees (employee_id, first_name, last_name, email, department, salary_level, internal_code) VALUES (20, 'Quinn', 'Ross', 'quinn.r@corp.com', 'Dev', 4, 'DEV-107');
INSERT INTO user_profiles (employee_id, bio) VALUES (20, 'Software Dev.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 20, 'Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 20, 'Code merged.');