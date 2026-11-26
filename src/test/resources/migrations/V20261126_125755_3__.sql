DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50)
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(id),
    deadline TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT, UPDATE ON project_tasks TO dev_user;

INSERT INTO departments (name, floor_number, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Marketing', 2, 250000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('HR', 3, 150000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Finance', 4, 300000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Legal', 5, 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, role_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 'Lead Dev');
INSERT INTO employees (first_name, last_name, email, salary, role_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 85000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, salary, role_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000, 'HR Assistant');
INSERT INTO employees (first_name, last_name, email, salary, role_title) VALUES ('David', 'Williams', 'david@company.com', 110000, 'Finance Manager');
INSERT INTO employees (first_name, last_name, email, salary, role_title) VALUES ('Eve', 'Davis', 'eve@company.com', 90000, 'Legal Counsel');

INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Cloud Migration', '2023-01-01', 1, 5);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Q1 Branding', '2023-02-01', 2, 3);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Retention Analysis', '2023-03-01', 3, 2);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Audit Report', '2023-04-01', 4, 4);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Policy Update', '2023-05-01', 5, 1);

INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (1, 'Design Architecture', 40, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (1, 'Setup DB', 20, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (2, 'Design Logo', 30, 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (2, 'Write Copy', 25, 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (3, 'Review Docs', 15, 3);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (4, 'Verify Ledgers', 50, 4);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (5, 'Draft Bylaws', 35, 5);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (1, 'Testing', 20, 1);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (2, 'Client Sync', 5, 2);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, assigned_employee_id) VALUES (3, 'Data Cleaning', 20, 3);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    performed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE skill_sets (
    id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE,
    proficiency_level INTEGER
);

CREATE TABLE employee_skills (
    employee_id INTEGER REFERENCES employees(id),
    skill_id INTEGER REFERENCES skill_sets(id),
    PRIMARY KEY (employee_id, skill_id)
);

CREATE TABLE office_assets (
    id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_date DATE,
    assigned_to_employee_id INTEGER REFERENCES employees(id)
);

CREATE TABLE internal_notes (
    id SERIAL PRIMARY KEY,
    note_content TEXT,
    is_private BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE document_archives (
    id SERIAL PRIMARY KEY,
    document_title VARCHAR(255),
    archive_year INTEGER,
    storage_path VARCHAR(500)
);

CREATE TABLE conference_rooms (
    id SERIAL PRIMARY KEY,
    room_name VARCHAR(50),
    capacity INTEGER,
    has_projector BOOLEAN DEFAULT TRUE
);

CREATE TABLE room_bookings (
    id SERIAL PRIMARY KEY,
    room_id INTEGER REFERENCES conference_rooms(id),
    booked_by_employee_id INTEGER REFERENCES employees(id),
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

CREATE TABLE performance_reviews (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    review_date DATE,
    score INTEGER,
    comments TEXT
);

CREATE TABLE training_programs (
    id SERIAL PRIMARY KEY,
    program_name VARCHAR(255),
    duration_days INTEGER
);

CREATE TABLE employee_training (
    employee_id INTEGER REFERENCES employees(id),
    training_id INTEGER REFERENCES training_programs(id),
    completion_date DATE
);

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    company_name VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE project_clients (
    project_id INTEGER REFERENCES projects(id),
    client_id INTEGER REFERENCES client_contacts(id)
);

CREATE TABLE system_settings (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

CREATE TABLE error_logs (
    id SERIAL PRIMARY KEY,
    error_code INTEGER,
    error_message TEXT,
    severity VARCHAR(20)
);

CREATE TABLE backup_history (
    id SERIAL PRIMARY KEY,
    backup_date TIMESTAMP,
    backup_size_mb INTEGER,
    is_success BOOLEAN
);

CREATE TABLE vendor_list (
    id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contract_start_date DATE,
    contract_end_date DATE
);

CREATE TABLE payroll_records (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    payment_amount NUMERIC(15,2),
    payment_date DATE
);