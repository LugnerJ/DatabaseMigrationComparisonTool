DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    status VARCHAR(50),
    hired_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_profiles (
    employee_id INT PRIMARY KEY REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    years_experience INT,
    last_updated TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INT DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    total_budget NUMERIC(15, 2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    author_id INT REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead INT REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN parent_task_id INT REFERENCES tasks(id);
ALTER TABLE tasks ADD COLUMN blockers_list TEXT[];
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_id INT;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN home_address TEXT;
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN certification_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level INT;
ALTER TABLE task_comments ADD COLUMN reaction_count INT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_reason TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE departments ALTER COLUMN is_remote_friendly SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN reaction_count SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 100;
ALTER TABLE employee_profiles ALTER COLUMN certification_status SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN internal_rank SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN region SET DEFAULT 'Global';
ALTER TABLE tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN is_edited SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN risk_level SET DEFAULT 'Low';
ALTER TABLE departments ALTER COLUMN cost_center_code SET DEFAULT 'N/A';
ALTER TABLE employee_profiles ALTER COLUMN preferred_language SET DEFAULT 'English';
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN start_assignment SET DEFAULT CURRENT_DATE;
ALTER TABLE task_comments ALTER COLUMN visibility_level SET DEFAULT 1;
ALTER TABLE employees ALTER COLUMN badge_number SET DEFAULT 'TBD';
ALTER TABLE projects ALTER COLUMN client_name SET DEFAULT 'Internal';
ALTER TABLE departments ALTER COLUMN facility_id SET DEFAULT 0;
ALTER TABLE employee_profiles ALTER COLUMN years_experience SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN office_location SET DEFAULT 'HQ';