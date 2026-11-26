DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    tax_id VARCHAR(50),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    home_address TEXT,
    date_of_birth DATE
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    due_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    assigned_date DATE,
    deadline DATE,
    priority INTEGER,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2019-03-22', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Johnson', 'bob.j@example.com', '2021-06-10', 65000.00);
INSERT INTO departments (department_id, dept_name, location, budget) VALUES (10, 'Engineering', 'New York', 1000000.00);
INSERT INTO departments (department_id, dept_name, location, budget) VALUES (20, 'Human Resources', 'Chicago', 500000.00);
INSERT INTO project_milestones (milestone_id, project_name, due_date, status, priority_level) VALUES (101, 'Cloud Migration', '2024-12-01', 'In Progress', 1);
INSERT INTO project_milestones (milestone_id, project_name, due_date, status, priority_level) VALUES (102, 'Security Audit', '2024-11-15', 'Pending', 2);
INSERT INTO employee_tasks (task_id, employee_id, task_description, assigned_date, deadline, priority, completion_percentage) VALUES (500, 1, 'Database optimization', '2024-05-01', '2024-06-01', 1, 50);
INSERT INTO employee_tasks (task_id, employee_id, task_description, assigned_date, deadline, priority, completion_percentage) VALUES (501, 2, 'Policy review', '2024-05-02', '2024-05-30', 2, 20);
INSERT INTO project_assignments (assignment_id, employee_id, milestone_id, role_name, hours_allocated, start_date, end_date) VALUES (1001, 1, 101, 'Lead Developer', 160, '2024-05-01', '2024-12-01');
INSERT INTO project_assignments (assignment_id, employee_id, milestone_id, role_name, hours_allocated, start_date, end_date) VALUES (1002, 2, 102, 'Coordinator', 80, '2024-05-01', '2024-11-15');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_milestones ADD COLUMN assigned_department_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN reviewed_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employee_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE employee_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_milestones ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE employee_tasks ALTER COLUMN task_description SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN milestone_id SET NOT NULL;
ALTER TABLE employees RENAME TO staff;
ALTER TABLE staff RENAME COLUMN first_name TO given_name;
ALTER TABLE staff RENAME COLUMN last_name TO family_name;
ALTER TABLE staff RENAME COLUMN given_name TO first_name;
ALTER TABLE staff RENAME COLUMN family_name TO last_name;
ALTER TABLE departments RENAME COLUMN dept_name TO department_name;
ALTER TABLE departments RENAME COLUMN department_name TO dept_name;
ALTER TABLE project_milestones RENAME COLUMN project_name TO title;
ALTER TABLE project_milestones RENAME COLUMN title TO project_name;
ALTER TABLE employee_tasks RENAME COLUMN task_description TO description;
ALTER TABLE employee_tasks RENAME COLUMN description TO task_description;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_role;
ALTER TABLE project_assignments RENAME COLUMN job_role TO role_name;
ALTER TABLE staff ALTER COLUMN salary TYPE NUMERIC(15, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE project_milestones ALTER COLUMN estimated_cost TYPE NUMERIC(15, 2);
ALTER TABLE project_assignments ALTER COLUMN hours_allocated TYPE INTEGER;
ALTER TABLE staff ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE staff ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN dept_name TYPE VARCHAR(150);
ALTER TABLE project_milestones ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE employee_tasks ALTER COLUMN task_description TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_name TYPE VARCHAR(150);
ALTER TABLE employee_details ALTER COLUMN emergency_contact_phone TYPE VARCHAR(30);
ALTER TABLE employee_details ALTER COLUMN emergency_contact_name TYPE VARCHAR(150);
ALTER TABLE employee_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE staff ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE staff DROP COLUMN middle_name;
ALTER TABLE staff DROP COLUMN phone_number;
ALTER TABLE departments DROP COLUMN manager_id;
ALTER TABLE departments DROP COLUMN office_code;
ALTER TABLE project_milestones DROP COLUMN estimated_cost;
ALTER TABLE project_milestones DROP COLUMN assigned_department_id;
ALTER TABLE employee_tasks DROP COLUMN notes;
ALTER TABLE employee_tasks DROP COLUMN reviewed_by;
ALTER TABLE project_assignments DROP COLUMN is_remote;
ALTER TABLE project_assignments DROP COLUMN travel_required;
ALTER TABLE staff RENAME TO employees