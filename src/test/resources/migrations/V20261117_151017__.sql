DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    dept_code VARCHAR(10) UNIQUE,
    manager_id INTEGER,
    office_room VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address TEXT,
    birth_date DATE,
    years_of_experience INTEGER,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level VARCHAR(20),
    project_manager_id INTEGER REFERENCES employees(emp_id),
    department_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    client_name VARCHAR(255),
    notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completion_percentage INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES employees(emp_id),
    last_updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    sentiment_score FLOAT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assignment_date DATE,
    allocation_percentage INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN training_completed_date DATE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE employees ADD COLUMN review_score FLOAT;
ALTER TABLE employees ADD COLUMN bonus_amount INTEGER;
ALTER TABLE employees ADD COLUMN stock_options INTEGER;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN dining_preference VARCHAR(100);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN keycard_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_pin VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN number_of_dependents INTEGER;
ALTER TABLE employees ADD COLUMN eye_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN hair_color VARCHAR(20);
ALTER TABLE employees ADD COLUMN shoe_size FLOAT;
ALTER TABLE employees ADD COLUMN clothing_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50)