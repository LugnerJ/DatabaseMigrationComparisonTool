DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user_1;
DROP USER IF EXISTS application_user_2;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE department_staff (
    staff_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user_1 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_2 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON department_staff TO application_user_1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_2;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_2;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user_2;

INSERT INTO departments (department_id, department_name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_limit) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_limit) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_limit) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO departments (department_id, department_name, office_location, budget_limit) VALUES (5, 'Support', 'Building E', 100000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (101, 'Alice', 'Smith', 'alice.smith@company.com', 85000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (102, 'Bob', 'Jones', 'bob.jones@company.com', 75000.00, 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@company.com', 65000.00, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (104, 'David', 'Davis', 'david.davis@company.com', 95000.00, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, salary, department_id) VALUES (105, 'Eve', 'Evans', 'eve.evans@company.com', 55000.00, 5);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (2, 'Website Redesign', '2023-03-01', '2023-09-01', 2, 'Pending');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status) VALUES (3, 'Internal Portal', '2023-06-01', '2024-01-01', 3, 'In Progress');

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed) VALUES (1001, 1, 'Setup AWS environment', 40.00, 35.00, TRUE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed) VALUES (1002, 1, 'Data migration', 80.00, 0.00, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed) VALUES (1003, 2, 'Design mockups', 20.00, 5.00, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, actual_hours, is_completed) VALUES (1004, 3, 'User authentication', 60.00, 20.00, FALSE);

INSERT INTO project_assignments (assignment_id, task_id, employee_id) VALUES (5001, 1001, 101);
INSERT INTO project_assignments (assignment_id, task_id, employee_id) VALUES (5002, 1002, 102);
INSERT INTO project_assignments (assignment_id, task_id, employee_id) VALUES (5003, 1003, 104);
INSERT INTO project_assignments (assignment_id, task_id, employee_id) VALUES (5004, 1004, 101);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE department_staff ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE department_staff ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN roles_in_task VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(8, 2);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

CREATE INDEX idx_employee_department ON employees(department_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_staff_employee ON department_staff(employee_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_project_priority ON projects(priority_level);
CREATE INDEX idx_employee_last_name ON employees(last_name);
CREATE INDEX idx_department_location ON departments(office_location);
CREATE INDEX idx_task_completed ON project_tasks(is_completed);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);