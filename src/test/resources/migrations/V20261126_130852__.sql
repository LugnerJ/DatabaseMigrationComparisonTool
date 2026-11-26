DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    head_of_department_id INT,
    office_location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    fiscal_year INT
);
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(department_id),
    role VARCHAR(50),
    employment_date DATE,
    salary_grade INT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES users_system(user_id),
    status VARCHAR(50),
    priority INT,
    total_budget DECIMAL(15, 2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    assigned_role VARCHAR(100),
    join_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    assignee_id INT REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    completion_percentage INT,
    notes TEXT,
    is_blocked BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    worker_id INT REFERENCES users_system(user_id),
    hours_logged INT,
    task_phase VARCHAR(50),
    verification_status VARCHAR(20)
);
ALTER TABLE departments ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN secondary_contact_id INT;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_system ADD COLUMN city VARCHAR(100);
ALTER TABLE users_system ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_reference_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN submission_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO departments (name, code, office_location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, office_location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, office_location) VALUES ('Sales', 'SAL', 'Building C');
INSERT INTO departments (name, code, office_location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (name, code, office_location) VALUES ('Marketing', 'MKT', 'Building E');
INSERT INTO users_system (username, email, first_name, last_name, role) VALUES ('admin', 'admin@corp.com', 'System', 'Admin', 'SUPER');
INSERT INTO users_system (username, email, first_name, last_name, role) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 'DEV');
INSERT INTO users_system (username, email, first_name, last_name, role) VALUES ('asmith', 'asmith@corp.com', 'Alice', 'Smith', 'MGR');
INSERT INTO users_system (username, email, first_name, last_name, role) VALUES ('bwayne', 'bwayne@corp.com', 'Bruce', 'Wayne', 'CEO');
INSERT INTO users_system (username, email, first_name, last_name, role) VALUES ('ckent', 'ckent@corp.com', 'Clark', 'Kent', 'DEV');
INSERT INTO projects (title, status, total_budget) VALUES ('Apollo', 'OPEN', 1000000.00);
INSERT INTO projects (title, status, total_budget) VALUES ('Zeus', 'OPEN', 500000.00);
INSERT INTO projects (title, status, total_budget) VALUES ('Poseidon', 'CLOSED', 250000.00);
INSERT INTO project_tasks (title, project_id, completion_percentage) VALUES ('Setup Server', 1, 100);
INSERT INTO project_tasks (title, project_id, completion_percentage) VALUES ('Define Schema', 1, 50);
INSERT INTO project_tasks (title, project_id, completion_percentage) VALUES ('Marketing Plan', 2, 20);
INSERT INTO project_tasks (title, project_id, completion_percentage) VALUES ('Budget Review', 2, 0);
INSERT INTO project_tasks (title, project_id, completion_percentage) VALUES ('Final Audit', 3, 100);
INSERT INTO project_assignments (task_id, worker_id, hours_logged) VALUES (1, 2, 40);
INSERT INTO project_assignments (task_id, worker_id, hours_logged) VALUES (2, 5, 20);
INSERT INTO project_assignments (task_id, worker_id, hours_logged) VALUES (3, 3, 10);
INSERT INTO project_assignments (task_id, worker_id, hours_logged) VALUES (4, 4, 5);
INSERT INTO project_assignments (task_id, worker_id, hours_logged) VALUES (5, 2, 80)