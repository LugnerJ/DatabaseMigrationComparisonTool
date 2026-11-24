DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER,
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated NUMERIC(5, 2),
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN linked_in_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
INSERT INTO departments (department_id, name, budget, location, internal_code) VALUES (1, 'Engineering', 500000.00, 'Floor 1', 'ENG-01');
INSERT INTO departments (department_id, name, budget, location, internal_code) VALUES (2, 'Design', 200000.00, 'Floor 2', 'DSG-02');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, phone_number) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 1, '2023-01-10', '555-0101');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, phone_number) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2023-02-15', '555-0102');
INSERT INTO projects (project_id, name, start_date, end_date, budget_allocated, status, client_name, priority_level) VALUES (101, 'Apollo', '2024-01-01', '2024-12-31', 100000.00, 'active', 'Client A', 1);
INSERT INTO projects (project_id, name, start_date, end_date, budget_allocated, status, client_name, priority_level) VALUES (102, 'Beta', '2024-03-01', '2024-09-01', 50000.00, 'planning', 'Client B', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, deadline, estimated_hours) VALUES (501, 101, 1, 'Database Design', 1, '2024-04-01 17:00:00', 40.00);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, deadline, estimated_hours) VALUES (502, 101, 2, 'UI Prototyping', 2, '2024-05-01 17:00:00', 30.00);
INSERT INTO task_comments (comment_id, task_id, author_id, content, visibility_level) VALUES (1001, 501, 1, 'Starting schema implementation', 'public');
INSERT INTO task_comments (comment_id, task_id, author_id, content, visibility_level) VALUES (1002, 502, 2, 'Waiting for wireframes', 'internal');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_experience) VALUES (1, 1, 'Senior Backend Engineer', ARRAY['SQL', 'Java', 'Python'], 10);
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills, years_experience) VALUES (2, 2, 'Senior UI Designer', ARRAY['Figma', 'CSS', 'JS'], 8);
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (1, 101, 1, 'Lead Dev', '2024-01-01');
INSERT INTO project_members (member_id, project_id, employee_id, role, joined_date) VALUES (2, 102, 2, 'Lead Designer', '2024-03-01');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, phase_name) VALUES (1, 101, 1, 160.00, 'Development');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, hours_allocated, phase_name) VALUES (2, 102, 2, 80.00, 'Design');