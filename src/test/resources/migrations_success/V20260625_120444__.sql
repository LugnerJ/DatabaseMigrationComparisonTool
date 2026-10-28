CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS app ;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_user, app_readonly;
GRANT ALL ON SCHEMA app TO app_admin;
CREATE TABLE app.users (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE app.projects (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  owner_id BIGINT NOT NULL,
  name VARCHAR(100) NOT NULL,
  description TEXT,
  status VARCHAR(20) NOT NULL DEFAULT 'active',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT fk_projects_owner FOREIGN KEY(owner_id) REFERENCES app.users(id) 
);
CREATE TABLE app.tasks (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  project_id BIGINT NOT NULL,
  assigned_user_id BIGINT,
  title VARCHAR(100) NOT NULL,
  description TEXT,
  status VARCHAR(20) NOT NULL DEFAULT 'pending',
  due_date DATE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT fk_tasks_project FOREIGN KEY(project_id) REFERENCES app.projects(id) ,
  CONSTRAINT fk_tasks_assignee FOREIGN KEY(assigned_user_id) REFERENCES app.users(id)
);
CREATE TABLE app.comments (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  task_id BIGINT NOT NULL,
  author_id BIGINT NOT NULL,
  comment TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT fk_comments_task FOREIGN KEY(task_id) REFERENCES app.tasks(id) ,
  CONSTRAINT fk_comments_author FOREIGN KEY(author_id) REFERENCES app.users(id) 
);
CREATE INDEX idx_projects_owner_id ON app.projects(owner_id);
CREATE INDEX idx_tasks_project_id ON app.tasks(project_id);
CREATE INDEX idx_tasks_assigned_user_id ON app.tasks(assigned_user_id);
CREATE INDEX idx_comments_task_id ON app.comments(task_id);
CREATE INDEX idx_comments_author_id ON app.comments(author_id);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.comments TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_readonly;
GRANT ALL ON ALL SEQUENCES IN SCHEMA app TO app_admin;