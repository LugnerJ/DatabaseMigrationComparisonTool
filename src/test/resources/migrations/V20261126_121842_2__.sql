DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    profile_data VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    owner_id INTEGER REFERENCES users_system(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags VARCHAR(500),
    metadata VARCHAR(1000)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    can_edit BOOLEAN DEFAULT TRUE,
    can_delete BOOLEAN DEFAULT FALSE,
    comments VARCHAR(500)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    details VARCHAR(4000),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    task_type VARCHAR(100),
    dependency_task_id INTEGER
);
INSERT INTO users_system (username, email, profile_data) VALUES ('admin_user', 'admin@corp.com', 'System administrator account');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha', 'Initial system rollout', 50000.00, 'active');
GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 1', 'Long description for task 1...', 10);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 2', 'Long description for task 2...', 20);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 3', 'Long description for task 3...', 30);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 4', 'Long description for task 4...', 40);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 5', 'Long description for task 5...', 50);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 6', 'Long description for task 6...', 60);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 7', 'Long description for task 7...', 70);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 8', 'Long description for task 8...', 80);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 9', 'Long description for task 9...', 90);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 10', 'Long description for task 10...', 100);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 11', 'Long description for task 11...', 11);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 12', 'Long description for task 12...', 12);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 13', 'Long description for task 13...', 13);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 14', 'Long description for task 14...', 14);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 15', 'Long description for task 15...', 15);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 16', 'Long description for task 16...', 16);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 17', 'Long description for task 17...', 17);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 18', 'Long description for task 18...', 18);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 19', 'Long description for task 19...', 19);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 20', 'Long description for task 20...', 20);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 21', 'Long description for task 21...', 21);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 22', 'Long description for task 22...', 22);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 23', 'Long description for task 23...', 23);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 24', 'Long description for task 24...', 24);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 25', 'Long description for task 25...', 25);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 26', 'Long description for task 26...', 26);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 27', 'Long description for task 27...', 27);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 28', 'Long description for task 28...', 28);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 29', 'Long description for task 29...', 29);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 30', 'Long description for task 30...', 30);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 31', 'Long description for task 31...', 31);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 32', 'Long description for task 32...', 32);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 33', 'Long description for task 33...', 33);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 34', 'Long description for task 34...', 34);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 35', 'Long description for task 35...', 35);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 36', 'Long description for task 36...', 36);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 37', 'Long description for task 37...', 37);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 38', 'Long description for task 38...', 38);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 39', 'Long description for task 39...', 39);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 40', 'Long description for task 40...', 40);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 41', 'Long description for task 41...', 41);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 42', 'Long description for task 42...', 42);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 43', 'Long description for task 43...', 43);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 44', 'Long description for task 44...', 44);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 45', 'Long description for task 45...', 45);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 46', 'Long description for task 46...', 46);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 47', 'Long description for task 47...', 47);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 48', 'Long description for task 48...', 48);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 49', 'Long description for task 49...', 49);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 50', 'Long description for task 50...', 50);
INSERT INTO project_tasks (title, details, complexity_score) VALUES ('Task 51', 'Long description for task 51...', 51)