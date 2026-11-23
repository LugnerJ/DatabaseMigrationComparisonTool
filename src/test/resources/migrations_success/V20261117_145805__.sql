DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    internal_code VARCHAR(50),
    office_room_number INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE,
    job_title VARCHAR(100),
    years_experience INTEGER,
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    priority_level INTEGER,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    documentation_url TEXT,
    is_internal BOOLEAN,
    estimated_hours INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date DATE,
    assigned_to_emp_id INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    category VARCHAR(100),
    tags TEXT[],
    hours_logged NUMERIC(8, 2),
    created_by_user VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_name VARCHAR(100),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE,
    priority_flag BOOLEAN,
    internal_note TEXT,
    revision_number INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_start_date DATE,
    assignment_end_date DATE,
    participation_percentage INTEGER,
    access_level VARCHAR(50),
    office_location VARCHAR(255),
    is_primary_assignment BOOLEAN
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN bonus_rate NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(8, 2);
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'Alice Smith', 'ENG-001', 101);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, TRUE, 'Bob Jones', 'HR-002', 202);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 85000.00, '2020-01-15', 1, TRUE, 'Senior Engineer', 5, '555-0101', 'Jane Doe');
INSERT INTO employees VALUES (102, 'Sara', 'Smith', 's.smith@company.com', 92000.00, '2019-03-20', 1, FALSE, 'Lead Developer', 7, '555-0102', 'Mike Smith');
INSERT INTO projects VALUES (1, 'Migration V2', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 250000.00, 'Global Corp', 1, 101, 'http://docs.internal', TRUE, 2000);
INSERT INTO tasks VALUES (1, 1, 'Database Schema', 'Design the new schema', '2023-06-01', 102, FALSE, 8, 'Backend', ARRAY['critical', 'db'], 40.00, 'admin');
INSERT INTO task_comments VALUES (1, 1, 'Looks good so far', 'John Doe', CURRENT_TIMESTAMP, TRUE, FALSE, 'Keep pushing', 1);
INSERT INTO project_assignments VALUES (1, 1, 102, 'Lead Backend', '2023-01-01', '2023-12-31', 100, 'FULL', 'Remote', TRUE);