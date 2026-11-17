DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INT,
    salary INT,
    performance_rating INT,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT,
    status VARCHAR(50),
    priority INT,
    FOREIGN KEY (manager_id) REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INT NOT NULL,
    employee_id INT NOT NULL,
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (assigned_to) REFERENCES employees(id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 250000);

INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_rating) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary, performance_rating) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 2, 85000, 4);

INSERT INTO projects (title, description, start_date, manager_id, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO projects (title, description, start_date, manager_id, status, priority) VALUES ('Mobile App Redesign', 'Update UI for iOS and Android', '2023-02-15', 2, 'Planning', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'UX Lead');

INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1, 'Setup VPC', 1, '2023-03-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (1, 'Database Schema Migration', 1, '2023-04-01', 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, deadline, estimated_hours) VALUES (2, 'Wireframes', 2, '2023-03-15', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN approved_by_id INT;
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN head_of_department_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN compliance_reqs TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INT;
ALTER TABLE project_tasks ADD COLUMN complexity_level INT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_date DATE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);