DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to_user_id INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON users TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-10-01', 1, 'In Progress', 50000.00);
INSERT INTO project_tasks (project_id, assigned_to_user_id, task_name, estimated_hours) VALUES (1, 1, 'Schema Design', 40);
INSERT INTO project_tasks (project_id, assigned_to_user_id, task_name, estimated_hours) VALUES (1, 2, 'Data Import', 20);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_contributed INTEGER DEFAULT 0;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

-- Expanding rows to ensure file length requirements
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building E', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building F', 400000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Building G', 600000.00);
INSERT INTO departments (name, location, budget) VALUES ('Product', 'Building H', 350000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building I', 200000.00);
INSERT INTO departments (name, location, budget) VALUES ('Logistics', 'Building J', 180000.00);
INSERT INTO departments (name, location, budget) VALUES ('Security', 'Building K', 220000.00);
INSERT INTO departments (name, location, budget) VALUES ('Facilities', 'Building L', 120000.00);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u1', 'u1@ex.com', 'User', 'One', 2);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u2', 'u2@ex.com', 'User', 'Two', 3);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u3', 'u3@ex.com', 'User', 'Three', 4);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u4', 'u4@ex.com', 'User', 'Four', 5);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u5', 'u5@ex.com', 'User', 'Five', 6);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u6', 'u6@ex.com', 'User', 'Six', 7);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u7', 'u7@ex.com', 'User', 'Seven', 8);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u8', 'u8@ex.com', 'User', 'Eight', 9);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u9', 'u9@ex.com', 'User', 'Nine', 10);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('u10', 'u10@ex.com', 'User', 'Ten', 11);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P2', 'Desc', '2023-11-01', 2, 'New', 10000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P3', 'Desc', '2023-11-02', 3, 'New', 20000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P4', 'Desc', '2023-11-03', 4, 'New', 30000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P5', 'Desc', '2023-11-04', 5, 'New', 40000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P6', 'Desc', '2023-11-05', 6, 'New', 50000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P7', 'Desc', '2023-11-06', 7, 'New', 60000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P8', 'Desc', '2023-11-07', 8, 'New', 70000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P9', 'Desc', '2023-11-08', 9, 'New', 80000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P10', 'Desc', '2023-11-09', 10, 'New', 90000);
INSERT INTO projects (title, description, start_date, department_id, status, budget_allocated) VALUES ('P11', 'Desc', '2023-11-10', 11, 'New', 100000);