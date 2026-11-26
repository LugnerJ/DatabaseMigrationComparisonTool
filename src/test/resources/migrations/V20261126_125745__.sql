DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    deadline DATE,
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON employee_profiles TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employee_profiles ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_log TEXT;

INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Engineering', 'New York', 5000000.00, 'ENG-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Marketing', 'London', 2000000.00, 'MKT-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Sales', 'Tokyo', 3500000.00, 'SAL-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('HR', 'Berlin', 1000000.00, 'HR-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Legal', 'Paris', 1500000.00, 'LEG-001');

INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Bob', 'White', 'bob.white@corp.com', 3);
INSERT INTO employees (first_name, last_name, email, dept_id) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4);

INSERT INTO projects (proj_name, status, priority, cost_estimate) VALUES ('Cloud Migration', 'Active', 1, 150000.00);
INSERT INTO projects (proj_name, status, priority, cost_estimate) VALUES ('Market Research', 'Planning', 2, 50000.00);
INSERT INTO projects (proj_name, status, priority, cost_estimate) VALUES ('Global Sales Drive', 'Active', 1, 250000.00);
INSERT INTO projects (proj_name, status, priority, cost_estimate) VALUES ('Compliance Review', 'Ongoing', 3, 75000.00);
INSERT INTO projects (proj_name, status, priority, cost_estimate) VALUES ('Employee Portal', 'Design', 2, 100000.00);

INSERT INTO project_tasks (proj_id, task_description, assigned_to, estimated_hours, priority_level) VALUES (1, 'Setup Servers', 1, 40, 'High');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, estimated_hours, priority_level) VALUES (1, 'Database Migration', 2, 80, 'High');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, estimated_hours, priority_level) VALUES (2, 'Competitor Analysis', 3, 30, 'Medium');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, estimated_hours, priority_level) VALUES (3, 'Campaign Setup', 4, 20, 'Medium');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, estimated_hours, priority_level) VALUES (5, 'User Feedback Loop', 5, 15, 'Low');