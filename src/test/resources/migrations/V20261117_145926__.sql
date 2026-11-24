DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS system_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS organizational_projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS organization_departments;
DROP USER IF EXISTS project_manager_admin;
DROP USER IF EXISTS developer_account;
CREATE USER project_manager_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organization_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES organization_departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    employee_grade INTEGER
);
CREATE TABLE organizational_projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES organization_departments(department_id),
    project_title VARCHAR(500),
    project_scope TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organizational_projects(project_id),
    phase_name VARCHAR(255),
    phase_order INTEGER,
    status_code VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organizational_projects(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_description VARCHAR(255)
);
CREATE TABLE system_tasks (
    task_id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(phase_id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES system_tasks(task_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON organization_departments TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON department_staff TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON organizational_projects TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON project_phases TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON system_tasks TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_admin;
GRANT SELECT ON organization_departments TO developer_account;
GRANT SELECT ON department_staff TO developer_account;
GRANT SELECT, INSERT ON organizational_projects TO developer_account;
GRANT SELECT, INSERT ON project_phases TO developer_account;
GRANT SELECT, INSERT ON project_members TO developer_account;
GRANT SELECT, INSERT, UPDATE ON system_tasks TO developer_account;
GRANT SELECT, INSERT ON task_comments TO developer_account;
GRANT SELECT, INSERT ON project_assignments TO developer_account;
ALTER TABLE organizational_projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE organizational_projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE department_staff ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE system_tasks ADD COLUMN priority_value INTEGER DEFAULT 1;
ALTER TABLE system_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_phases ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50) DEFAULT 'PUBLIC';
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(50) DEFAULT 'PENDING';
ALTER TABLE project_assignments ADD COLUMN actual_hours_spent INTEGER DEFAULT 0;
INSERT INTO organization_departments (department_name, office_location, budget_allocation) VALUES ('Research', 'Building A', 500000.00);
INSERT INTO organization_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building B', 750000.00);
INSERT INTO department_staff (department_id, first_name, last_name, email_address, hire_date, employee_grade) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 5);
INSERT INTO department_staff (department_id, first_name, last_name, email_address, hire_date, employee_grade) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', '2019-05-22', 4);
INSERT INTO organizational_projects (department_id, project_title, project_scope, start_date, end_date, priority_level) VALUES (1, 'Cloud Migration', 'Migrate on-premise to AWS', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_phases (project_id, phase_name, phase_order, status_code) VALUES (1, 'Planning', 1, 'IN_PROGRESS');
INSERT INTO system_tasks (phase_id, task_name, description, deadline, estimated_hours) VALUES (1, 'Analysis', 'Requirement gathering phase', '2023-02-01', 40);
INSERT INTO task_comments (task_id, staff_id, comment_text) VALUES (1, 1, 'Started the analysis phase successfully.');
INSERT INTO project_assignments (task_id, staff_id, completion_status) VALUES (1, 2, 'IN_PROGRESS');