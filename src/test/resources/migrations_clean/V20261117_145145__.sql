DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_records;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_contacts;
DROP TABLE IF EXISTS employee_data;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_data (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_contacts (
    contact_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_data(employee_id),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(150),
    emergency_phone_number VARCHAR(20),
    notes TEXT
);
CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_data(employee_id),
    review_date DATE,
    rating INTEGER,
    comments TEXT
);
CREATE TABLE project_records (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_records(project_id),
    employee_id INTEGER REFERENCES employee_data(employee_id),
    role_description VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_records(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_records(project_id),
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    log_details TEXT,
    action_type VARCHAR(50)
);
ALTER TABLE employee_data ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE employee_data ADD COLUMN nationality VARCHAR(50);
ALTER TABLE project_records ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_name VARCHAR(150);
ALTER TABLE employee_contacts ADD COLUMN alternate_email VARCHAR(255);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_viewer;
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO employee_data (full_name, email_address, department_id) VALUES ('John Doe', 'john.doe@corp.com', 1);
INSERT INTO employee_data (full_name, email_address, department_id) VALUES ('Jane Smith', 'jane.smith@corp.com', 2);
INSERT INTO project_records (project_title, status, priority_level) VALUES ('Migration Phase 1', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'User Setup', 2);
INSERT INTO project_logs (project_id, log_details, action_type) VALUES (1, 'Initial Setup Complete', 'CREATE');
INSERT INTO employee_contacts (employee_id, phone_number, emergency_contact_name) VALUES (1, '555-0101', 'Alice Doe');
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (1, '2023-12-01', 5);
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Project Manager');
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 200000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Support', 'Building A', 100000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Finance', 'Building B', 250000.00);
INSERT INTO employee_data (full_name, email_address, department_id) VALUES ('Alice Johnson', 'alice.j@corp.com', 3);
INSERT INTO employee_data (full_name, email_address, department_id) VALUES ('Bob Brown', 'bob.b@corp.com', 4);
INSERT INTO employee_data (full_name, email_address, department_id) VALUES ('Charlie Davis', 'charlie.d@corp.com', 5);
INSERT INTO project_records (project_title, status, priority_level) VALUES ('Q4 Marketing Campaign', 'Planned', 2);
INSERT INTO project_records (project_title, status, priority_level) VALUES ('Infrastructure Upgrade', 'Blocked', 1);
INSERT INTO project_records (project_title, status, priority_level) VALUES ('Employee Benefits Review', 'Active', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Define Budget', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Design Creative', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (3, 'Backup Database', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (3, 'Patch Servers', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (4, 'Survey Employees', 3);
INSERT INTO project_logs (project_id, log_details, action_type) VALUES (2, 'Campaign initiated', 'START');
INSERT INTO project_logs (project_id, log_details, action_type) VALUES (3, 'Blocked due to hardware', 'STATUS_CHANGE');
INSERT INTO project_logs (project_id, log_details, action_type) VALUES (4, 'Form created', 'CREATE');
INSERT INTO employee_contacts (employee_id, phone_number, emergency_contact_name) VALUES (2, '555-0102', 'Bob Smith');
INSERT INTO employee_contacts (employee_id, phone_number, emergency_contact_name) VALUES (3, '555-0103', 'Eve Johnson');
INSERT INTO employee_contacts (employee_id, phone_number, emergency_contact_name) VALUES (4, '555-0104', 'Frank Brown');
INSERT INTO employee_contacts (employee_id, phone_number, emergency_contact_name) VALUES (5, '555-0105', 'Grace Davis');
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (2, '2023-11-15', 4);
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (3, '2023-10-20', 3);
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (4, '2023-09-05', 5);
INSERT INTO employee_performance (employee_id, review_date, rating) VALUES (5, '2023-08-12', 4);