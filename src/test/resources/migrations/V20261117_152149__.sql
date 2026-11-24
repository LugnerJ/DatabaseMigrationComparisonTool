DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    access_level INTEGER
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES roles(role_id)
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(200),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Chicago', 1500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 3000000.00);

INSERT INTO roles (title, access_level) VALUES ('Manager', 10);
INSERT INTO roles (title, access_level) VALUES ('Developer', 5);
INSERT INTO roles (title, access_level) VALUES ('Analyst', 5);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, role_id) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 1, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, role_id) VALUES ('Bob', 'Johnson', 'bob@example.com', '2021-03-22', 1, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, role_id) VALUES ('Charlie', 'Brown', 'charlie@example.com', '2022-06-10', 3, 3);

INSERT INTO employee_details (employee_id, address_line1, city, state, postal_code) VALUES (1, '123 Maple St', 'New York', 'NY', '10001');
INSERT INTO employee_details (employee_id, address_line1, city, state, postal_code) VALUES (2, '456 Oak Ave', 'Brooklyn', 'NY', '11201');
INSERT INTO employee_details (employee_id, address_line1, city, state, postal_code) VALUES (3, '789 Pine Rd', 'San Jose', 'CA', '95101');

INSERT INTO projects (name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (name, start_date, end_date, department_id, status) VALUES ('Q4 Campaign', '2023-09-01', '2023-11-30', 3, 'Planning');

INSERT INTO project_tasks (project_id, description, priority, assigned_to) VALUES (1, 'Setup Database Clusters', 1, 2);
INSERT INTO project_tasks (project_id, description, priority, assigned_to) VALUES (1, 'Optimize Queries', 2, 2);
INSERT INTO project_tasks (project_id, description, priority, assigned_to) VALUES (2, 'Design Social Ads', 1, 3);

INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Alpha Release', '2023-06-30', TRUE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (1, 'Beta Release', '2023-09-30', FALSE);
INSERT INTO project_milestones (project_id, milestone_name, due_date, is_completed) VALUES (2, 'Kickoff', '2023-09-05', TRUE);

INSERT INTO project_assignments (project_id, employee_id, hours_allocated, start_date, end_date) VALUES (1, 1, 500, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, start_date, end_date) VALUES (1, 2, 1200, '2023-01-01', '2023-12-31');
INSERT INTO project_assignments (project_id, employee_id, hours_allocated, start_date, end_date) VALUES (2, 3, 300, '2023-09-01', '2023-11-30');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE roles ADD COLUMN description TEXT;
ALTER TABLE roles ADD COLUMN seniority_years INTEGER;
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN note_details TEXT;
ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE roles ALTER COLUMN title SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN city SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN milestone_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN description SET NOT NULL;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_milestones ADD COLUMN priority_index INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN work_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
ALTER TABLE roles ADD COLUMN permissions_json TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20) DEFAULT 'Assigned';
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN description TEXT;