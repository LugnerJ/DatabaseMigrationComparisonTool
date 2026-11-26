DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    building_name VARCHAR(255),
    city VARCHAR(100),
    floor_count INTEGER,
    has_elevator BOOLEAN,
    reception_desk_available BOOLEAN,
    emergency_contact_number VARCHAR(50),
    is_fully_accessible BOOLEAN,
    last_safety_inspection DATE,
    maintenance_status VARCHAR(50)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    manager_name VARCHAR(150),
    is_active BOOLEAN,
    established_date DATE,
    department_code VARCHAR(10),
    contact_email VARCHAR(255),
    internal_phone_extension VARCHAR(20)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    job_title VARCHAR(100),
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    email_address VARCHAR(255),
    is_remote BOOLEAN,
    working_hours_per_week INTEGER,
    skills_list TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    task_description TEXT,
    deadline_date DATE,
    priority_level INTEGER,
    assigned_by_emp_id INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN,
    estimated_hours_to_complete INTEGER,
    current_status VARCHAR(50),
    project_codename VARCHAR(100),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_date DATE,
    is_lead BOOLEAN,
    role_description VARCHAR(255),
    percentage_of_effort NUMERIC(5, 2),
    is_archived BOOLEAN,
    approval_status VARCHAR(50),
    comments TEXT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON office_locations TO project_manager_user;

GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT ON office_locations TO data_analyst_user;

INSERT INTO office_locations VALUES (1, 'North Tower', 'New York', 20, TRUE, TRUE, '555-0101', TRUE, '2023-05-15', 'Excellent');
INSERT INTO office_locations VALUES (2, 'Tech Park A', 'San Francisco', 5, TRUE, FALSE, '555-0102', TRUE, '2023-08-20', 'Good');
INSERT INTO office_locations VALUES (3, 'Logistics Hub', 'Chicago', 2, FALSE, TRUE, '555-0103', FALSE, '2023-11-10', 'Fair');
INSERT INTO office_locations VALUES (4, 'Executive Suite', 'London', 10, TRUE, TRUE, '555-0104', TRUE, '2023-12-01', 'Excellent');
INSERT INTO office_locations VALUES (5, 'Design Studio', 'Berlin', 3, TRUE, TRUE, '555-0105', TRUE, '2024-01-10', 'Excellent');

INSERT INTO departments VALUES (10, 'Finance', 500000.00, 1, 'Alice Smith', TRUE, '2020-01-01', 'FIN-01', 'finance@company.com', '101');
INSERT INTO departments VALUES (20, 'Development', 750000.00, 2, 'Bob Jones', TRUE, '2020-02-15', 'DEV-02', 'dev@company.com', '102');
INSERT INTO departments VALUES (30, 'Operations', 300000.00, 3, 'Charlie Brown', TRUE, '2020-03-20', 'OPS-03', 'ops@company.com', '103');
INSERT INTO departments VALUES (40, 'Management', 1000000.00, 4, 'Diane Prince', TRUE, '2019-06-01', 'MGT-04', 'mgt@company.com', '104');
INSERT INTO departments VALUES (50, 'Creative', 250000.00, 5, 'Edward Norton', TRUE, '2021-04-10', 'CRT-05', 'creative@company.com', '105');

INSERT INTO employees VALUES (101, 'John Doe', 'Analyst', 85000, '2021-06-01', 10, 'john.doe@email.com', FALSE, 40, 'SQL, Excel, Python');
INSERT INTO employees VALUES (102, 'Jane Smith', 'Developer', 95000, '2021-07-15', 20, 'jane.smith@email.com', TRUE, 40, 'Java, C++, Docker');
INSERT INTO employees VALUES (103, 'Mike Ross', 'Operations Mgr', 70000, '2022-01-10', 30, 'mike.ross@email.com', FALSE, 40, 'Logistics, Planning');
INSERT INTO employees VALUES (104, 'Sarah Connor', 'Executive', 150000, '2019-09-01', 40, 'sarah.connor@email.com', FALSE, 45, 'Leadership, Strategy');
INSERT INTO employees VALUES (105, 'Tom Hardy', 'Designer', 65000, '2022-03-15', 50, 'tom.hardy@email.com', TRUE, 35, 'Adobe Suite, UI/UX');

INSERT INTO tasks VALUES (1001, 'Database Migration', '2024-12-31', 1, 104, FALSE, 80, 'In Progress', 'Project-A', '2024-10-01 09:00:00');
INSERT INTO tasks VALUES (1002, 'Frontend Redesign', '2024-11-15', 2, 104, FALSE, 120, 'Pending', 'Project-B', '2024-10-01 10:00:00');
INSERT INTO tasks VALUES (1003, 'Weekly Audit', '2024-10-31', 3, 101, FALSE, 10, 'On Track', 'Internal', '2024-10-01 11:00:00');
INSERT INTO tasks VALUES (1004, 'Resource Optimization', '2024-12-01', 2, 103, FALSE, 40, 'Pending', 'Ops-Shift', '2024-10-01 12:00:00');
INSERT INTO tasks VALUES (1005, 'New Logo Concept', '2024-10-15', 3, 105, FALSE, 20, 'Active', 'Brand-24', '2024-10-01 13:00:00');

INSERT INTO project_assignments VALUES (1, 101, 1001, '2024-10-01', TRUE, 'Lead Analyst', 50.00, FALSE, 'Approved', 'Good progress');
INSERT INTO project_assignments VALUES (2, 102, 1002, '2024-10-01', TRUE, 'Lead Developer', 75.00, FALSE, 'Approved', 'Starting soon');
INSERT INTO project_assignments VALUES (3, 101, 1003, '2024-10-01', FALSE, 'Reviewer', 10.00, FALSE, 'Pending', 'Waiting for input');
INSERT INTO project_assignments VALUES (4, 103, 1004, '2024-10-01', TRUE, 'Coordinator', 40.00, FALSE, 'Approved', 'Need resources');
INSERT INTO project_assignments VALUES (5, 105, 1005, '2024-10-01', TRUE, 'Creative Lead', 30.00, FALSE, 'Approved', 'Brainstorming');