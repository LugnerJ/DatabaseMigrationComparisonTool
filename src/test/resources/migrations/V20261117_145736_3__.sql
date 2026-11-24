DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    middle_name VARCHAR(100),
    social_security_number VARCHAR(11),
    date_of_birth DATE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(50),
    job_title VARCHAR(100),
    office_location VARCHAR(100)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) UNIQUE NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    head_of_department_id INT REFERENCES employees(employee_id),
    foundation_year INT,
    building_floor INT,
    primary_language VARCHAR(50) DEFAULT 'English',
    is_operational BOOLEAN DEFAULT TRUE,
    internal_phone_extension VARCHAR(10),
    category VARCHAR(50),
    max_capacity INT,
    cost_center_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority_level INT DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'Planned',
    project_manager_id INT REFERENCES employees(employee_id),
    is_confidential BOOLEAN DEFAULT FALSE,
    description TEXT,
    client_name VARCHAR(255),
    objective VARCHAR(500),
    notes TEXT,
    milestone_count INT DEFAULT 0
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    weekly_hours INT DEFAULT 40,
    is_lead BOOLEAN DEFAULT FALSE,
    special_access_level INT DEFAULT 0,
    availability_percentage INT DEFAULT 100
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_employee_id INT REFERENCES employees(employee_id),
    task_description TEXT NOT NULL,
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2) DEFAULT 0.00,
    task_status VARCHAR(50) DEFAULT 'Pending',
    dependency_task_id INT REFERENCES project_tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority VARCHAR(20) DEFAULT 'Medium',
    category VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN country_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_office_id INT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_score INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;

INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('John', 'Doe', 'john.doe@company.com', 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, job_title) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 'Project Manager');
INSERT INTO departments (department_name, department_code, budget) VALUES ('Engineering', 'ENG01', 500000.00);
INSERT INTO projects (project_name, start_date, department_id, budget_allocated) VALUES ('Migration Alpha', CURRENT_DATE, 1, 150000.00);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Initial Database Design', 'High');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'User Authentication Logic', 'High');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'API Integration', 'Medium');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'UI Component Development', 'Medium');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Unit Testing Suite', 'Medium');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Documentation Writing', 'Low');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Deployment Pipeline', 'High');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Load Testing', 'Medium');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Performance Tuning', 'High');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Backup Implementation', 'High');