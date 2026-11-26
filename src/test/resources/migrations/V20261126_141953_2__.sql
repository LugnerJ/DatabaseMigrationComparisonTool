DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS access_logs;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS read_only_user;
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE access_logs (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100),
    action_type VARCHAR(50),
    ip_address VARCHAR(45),
    event_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@company.com', 1, 80000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane@company.com', 2, 75000);
INSERT INTO projects (title, description, department_id, budget_allocated) VALUES ('Database Migration', 'Migrate to Postgres 16', 1, 50000);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Schema Design', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Import', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Testing', 30);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO dev_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN secondary_department_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN assignee_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN client_feedback TEXT;
ALTER TABLE access_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE access_logs ADD COLUMN user_agent TEXT;
ALTER TABLE access_logs ADD COLUMN resource_requested VARCHAR(255);
ALTER TABLE access_logs ADD COLUMN http_status_code INTEGER;
ALTER TABLE access_logs ADD COLUMN processing_time_ms INTEGER;
ALTER TABLE departments ADD COLUMN division VARCHAR(50);
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN audit_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_web_portal VARCHAR(255);
ALTER TABLE departments ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE departments ADD COLUMN needs_compliance_review BOOLEAN;
ALTER TABLE departments ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN vendor_id INTEGER;
ALTER TABLE departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN;
ALTER TABLE departments ADD COLUMN assigned_fleet_id INTEGER;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN janitor_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_proximity VARCHAR(50);
ALTER TABLE departments ADD COLUMN keycard_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN server_room_access BOOLEAN;
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN fiber_optic_available BOOLEAN;
ALTER TABLE departments ADD COLUMN backup_power_source VARCHAR(50);
ALTER TABLE departments ADD COLUMN air_conditioning_zone VARCHAR(10);
ALTER TABLE departments ADD COLUMN ventilation_system_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN cleaning_frequency_days INTEGER;
ALTER TABLE departments ADD COLUMN furniture_inventory_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN ergonomic_chair_count INTEGER;
ALTER TABLE departments ADD COLUMN desk_count INTEGER;
ALTER TABLE departments ADD COLUMN printer_count INTEGER;
ALTER TABLE departments ADD COLUMN whiteboard_count INTEGER;
ALTER TABLE departments ADD COLUMN projector_model VARCHAR(50);
ALTER TABLE departments ADD COLUMN lighting_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN window_count INTEGER;
ALTER TABLE departments ADD COLUMN carpet_cleaning_date DATE;
ALTER TABLE departments ADD COLUMN ceiling_height_meters NUMERIC(4,2);
ALTER TABLE departments ADD COLUMN floor_material VARCHAR(50);
ALTER TABLE departments ADD COLUMN acoustic_rating INTEGER;
ALTER TABLE departments ADD COLUMN insulation_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN seismic_safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN water_usage_liters_per_day NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN recycling_bin_count INTEGER;
ALTER TABLE departments ADD COLUMN plant_count INTEGER;
ALTER TABLE departments ADD COLUMN temperature_setpoint_celsius NUMERIC(4,1)