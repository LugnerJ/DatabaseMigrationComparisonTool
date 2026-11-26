DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    building_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_id INTEGER,
    manager_name VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (office_id) REFERENCES office_locations(location_id)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    salary DECIMAL(15, 2),
    performance_rating INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    owner_emp_id INTEGER,
    status VARCHAR(50),
    FOREIGN KEY (owner_emp_id) REFERENCES employee_details(emp_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    joined_date DATE,
    hours_allocated INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employee_details(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    due_date DATE,
    is_completed BOOLEAN,
    complexity_score INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employee_details(emp_id)
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    user_identifier VARCHAR(100),
    execution_time TIMESTAMP,
    affected_table VARCHAR(100),
    query_details TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON office_locations, departments, employee_details, projects, project_members, project_tasks, system_audit_logs TO application_user;
GRANT SELECT ON office_locations, departments, employee_details, projects, project_members, project_tasks TO read_only_user;

INSERT INTO office_locations (location_id, location_name, floor_number, building_code) VALUES (1, 'Headquarters', 1, 'A1');
INSERT INTO office_locations (location_id, location_name, floor_number, building_code) VALUES (2, 'Innovation Hub', 5, 'B2');
INSERT INTO departments (dept_id, dept_name, office_id, budget_allocation) VALUES (101, 'Engineering', 1, 500000.00);
INSERT INTO departments (dept_id, dept_name, office_id, budget_allocation) VALUES (102, 'Marketing', 2, 250000.00);
INSERT INTO employee_details (emp_id, first_name, last_name, email, department_id, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 101, 95000.00);
INSERT INTO employee_details (emp_id, first_name, last_name, email, department_id, salary) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 102, 80000.00);
INSERT INTO projects (project_id, project_name, owner_emp_id, priority_level) VALUES (5001, 'Migration V2', 1, 1);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1, 5001, 1, 'Lead Developer');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, is_completed) VALUES (9001, 5001, 'Initial Setup', 1, TRUE);

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN date_of_birth DATE;
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN client_identifier INTEGER;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier INTEGER;