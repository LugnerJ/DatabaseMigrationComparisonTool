DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    office_location VARCHAR(100),
    floor_number INTEGER
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    years_of_service INTEGER,
    status VARCHAR(50),
    emergency_contact VARCHAR(255),
    remote_work_eligible BOOLEAN,
    performance_score INTEGER,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    total_estimated_hours INTEGER,
    priority_level VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    is_internal BOOLEAN,
    documentation_link TEXT,
    owner_id INTEGER REFERENCES employee_profiles(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employee_profiles(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_points INTEGER,
    actual_points INTEGER,
    status VARCHAR(50),
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employee_profiles(id),
    comment_text TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal_note BOOLEAN,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_profiles TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;

INSERT INTO departments (name, budget, manager_name, office_location, floor_number) VALUES ('Engineering', 5000000.00, 'Alice Smith', 'Building A', 2);
INSERT INTO departments (name, budget, manager_name, office_location, floor_number) VALUES ('Marketing', 2000000.00, 'Bob Jones', 'Building B', 1);

INSERT INTO employee_profiles (department_id, full_name, email, hire_date, years_of_service, status, performance_score) VALUES (1, 'Charlie Dev', 'charlie@corp.com', '2020-01-15', 4, 'Active', 95);
INSERT INTO employee_profiles (department_id, full_name, email, hire_date, years_of_service, status, performance_score) VALUES (1, 'David Coder', 'david@corp.com', '2021-03-10', 3, 'Active', 88);

INSERT INTO projects (project_name, start_date, end_date, total_estimated_hours, priority_level, budget_allocated, client_name, is_internal, owner_id) VALUES ('Alpha System', '2023-01-01', '2024-01-01', 1000, 'High', 100000.00, 'Client X', FALSE, 1);

INSERT INTO tasks (project_id, assigned_to, title, description, estimated_points, status, due_date) VALUES (1, 1, 'Setup DB', 'Initialize the database schema', 5, 'In Progress', '2023-02-01');
INSERT INTO tasks (project_id, assigned_to, title, description, estimated_points, status, due_date) VALUES (1, 2, 'Auth Module', 'Implement OAuth', 8, 'Pending', '2023-03-01');

INSERT INTO task_comments (task_id, author_id, comment_text, is_internal_note) VALUES (1, 1, 'Database schema finalized', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_internal_note) VALUES (2, 2, 'Pending API credentials', TRUE);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, start_date) VALUES (1, 1, 'Lead Developer', 100, '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percentage, start_date) VALUES (1, 2, 'Backend Developer', 50, '2023-01-01');

ALTER TABLE departments ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_status_update TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20) DEFAULT 'Medium';
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_lead BOOLEAN DEFAULT FALSE;