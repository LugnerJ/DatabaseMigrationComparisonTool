DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    location_city VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 85000.00, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', 75000.00, 'System Administrator');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@example.com', 95000.00, 'Project Manager');
INSERT INTO company_departments (department_name, manager_id, location_city, budget) VALUES ('Engineering', 3, 'New York', 500000.00);
INSERT INTO projects (project_name, start_date, department_id, status) VALUES ('Migration Alpha', '2023-01-01', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Setup DB Schema', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Configure Network', '2023-02-15', 2);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor VARCHAR(100)
);
CREATE TABLE skill_sets (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE,
    difficulty_level INTEGER
);
CREATE TABLE employee_skills (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    skill_id INTEGER REFERENCES skill_sets(skill_id)
);
CREATE TABLE budget_history (
    history_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    amount_change NUMERIC(15, 2),
    reason TEXT
);
CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    contact_name VARCHAR(100),
    contact_email VARCHAR(255)
);
CREATE TABLE document_storage (
    doc_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    file_path TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE conference_rooms (
    room_id SERIAL PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INTEGER
);
CREATE TABLE room_bookings (
    booking_id SERIAL PRIMARY KEY,
    room_id INTEGER REFERENCES conference_rooms(room_id),
    start_time TIMESTAMP,
    end_time TIMESTAMP
);
CREATE TABLE feedback_forms (
    feedback_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    score INTEGER,
    comments TEXT
);
CREATE TABLE team_events (
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_date DATE
);
CREATE TABLE vendor_list (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start DATE
);
CREATE TABLE equipment_inventory (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    purchase_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE security_clearances (
    clearance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    level_code VARCHAR(10),
    granted_date DATE
);
CREATE TABLE software_licenses (
    license_id SERIAL PRIMARY KEY,
    software_name VARCHAR(255),
    expiry_date DATE
);
CREATE TABLE training_programs (
    program_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    instructor VARCHAR(100)
);
CREATE TABLE employee_trainings (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    program_id INTEGER REFERENCES training_programs(program_id),
    completed BOOLEAN
);
CREATE TABLE vacation_requests (
    request_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE incident_reports (
    report_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    description TEXT,
    severity VARCHAR(20)
);
CREATE TABLE policy_documents (
    policy_id SERIAL PRIMARY KEY,
    policy_name VARCHAR(255),
    version_number VARCHAR(10)
);