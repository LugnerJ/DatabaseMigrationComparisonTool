DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    email VARCHAR(255) UNIQUE,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id)
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description VARCHAR(255),
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT ON tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);

INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('John', 'Doe', 1, 'john@example.com');
INSERT INTO employees (first_name, last_name, department_id, email) VALUES ('Jane', 'Smith', 1, 'jane@example.com');

INSERT INTO projects (title, start_date, manager_id) VALUES ('Alpha', '2023-01-01', 1);
INSERT INTO projects (title, start_date, manager_id) VALUES ('Beta', '2023-02-01', 2);

INSERT INTO tasks (project_id, description, status) VALUES (1, 'Setup DB', 'Done');
INSERT INTO tasks (project_id, description, status) VALUES (1, 'Write API', 'In Progress');
INSERT INTO tasks (project_id, description, status) VALUES (2, 'Design UI', 'Pending');

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'Contributor');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action VARCHAR(255),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_config (key, value) VALUES ('env', 'production');
INSERT INTO system_config (key, value) VALUES ('version', '1.0.0');

CREATE TABLE feature_flags (
    feature_name VARCHAR(100) PRIMARY KEY,
    is_enabled BOOLEAN
);

INSERT INTO feature_flags (feature_name, is_enabled) VALUES ('new_dashboard', TRUE);
INSERT INTO feature_flags (feature_name, is_enabled) VALUES ('beta_api', FALSE);

CREATE TABLE client_contacts (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    phone VARCHAR(50)
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255),
    purchase_value NUMERIC(15, 2)
);

CREATE TABLE training_records (
    record_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    course_name VARCHAR(255),
    completion_date DATE
);

CREATE TABLE office_supplies (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    stock_count INTEGER
);

CREATE TABLE vehicle_fleet (
    vehicle_id SERIAL PRIMARY KEY,
    plate_number VARCHAR(20),
    model VARCHAR(100)
);

CREATE TABLE software_licenses (
    license_id SERIAL PRIMARY KEY,
    software_name VARCHAR(255),
    expiry_date DATE
);

CREATE TABLE document_archives (
    doc_id SERIAL PRIMARY KEY,
    doc_title VARCHAR(255),
    archived_date TIMESTAMP
);

CREATE TABLE team_events (
    event_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_date TIMESTAMP
);

CREATE TABLE knowledge_base (
    article_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    content TEXT
);

CREATE TABLE vendor_list (
    vendor_id SERIAL PRIMARY KEY,
    vendor_name VARCHAR(255),
    contact_email VARCHAR(255)
);

CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    subject VARCHAR(255),
    severity VARCHAR(50)
);

CREATE TABLE invoice_headers (
    invoice_id SERIAL PRIMARY KEY,
    total_amount NUMERIC(15, 2),
    invoice_date DATE
);

CREATE TABLE meeting_minutes (
    meeting_id SERIAL PRIMARY KEY,
    summary TEXT,
    meeting_date TIMESTAMP
);

CREATE TABLE skill_matrix (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100),
    level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE
);

CREATE TABLE server_inventory (
    server_id SERIAL PRIMARY KEY,
    hostname VARCHAR(255),
    ip_address VARCHAR(45)
);

CREATE TABLE backup_schedules (
    schedule_id SERIAL PRIMARY KEY,
    description VARCHAR(255),
    cron_expression VARCHAR(100)
);

CREATE TABLE network_devices (
    device_id SERIAL PRIMARY KEY,
    device_type VARCHAR(100),
    serial_number VARCHAR(100)
);

CREATE TABLE maintenance_logs (
    log_id SERIAL PRIMARY KEY,
    device_id INTEGER,
    performed_by VARCHAR(100),
    log_date TIMESTAMP
);