DROP TABLE IF EXISTS "project_tasks";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "admin_user";
DROP USER IF EXISTS "readonly_user";

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "budget" NUMERIC(15, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments"("id"),
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "hire_date" DATE DEFAULT CURRENT_DATE,
    "salary" INTEGER,
    "role" VARCHAR(50)
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "start_date" DATE,
    "end_date" DATE,
    "status" VARCHAR(50) DEFAULT 'planned',
    "priority" INTEGER DEFAULT 1,
    "manager_id" INTEGER REFERENCES "employees"("id")
);

CREATE TABLE "project_tasks" (
    "id" SERIAL PRIMARY KEY,
    "project_id" INTEGER REFERENCES "projects"("id"),
    "assigned_to" INTEGER REFERENCES "employees"("id"),
    "title" VARCHAR(255),
    "description" TEXT,
    "due_date" TIMESTAMP,
    "completed" BOOLEAN DEFAULT FALSE,
    "effort_hours" INTEGER
);

CREATE USER "admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "readonly_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "admin_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "readonly_user";

ALTER TABLE "employees" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "employees" ADD COLUMN "office_room" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;

ALTER TABLE "projects" ADD COLUMN "budget_cap" INTEGER;
ALTER TABLE "projects" ADD COLUMN "client_name" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "is_billable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "confidential" BOOLEAN DEFAULT FALSE;

ALTER TABLE "project_tasks" ADD COLUMN "priority_level" VARCHAR(20);
ALTER TABLE "project_tasks" ADD COLUMN "review_requested" BOOLEAN DEFAULT FALSE;
ALTER TABLE "project_tasks" ADD COLUMN "created_by" INTEGER;
ALTER TABLE "project_tasks" ADD COLUMN "last_modified" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "project_tasks" ADD COLUMN "external_ref_id" VARCHAR(100);

ALTER TABLE "departments" ADD COLUMN "head_of_department" INTEGER;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "departments" ADD COLUMN "internal_code" VARCHAR(20);
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN DEFAULT TRUE;
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;

INSERT INTO "departments" ("name", "location", "budget") VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Human Resources', 'Building B', 100000.00);
INSERT INTO "departments" ("name", "location", "budget") VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary") VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary") VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 85000);
INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary") VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO "projects" ("name", "status", "priority", "manager_id") VALUES ('Migration v16', 'in-progress', 1, 1);
INSERT INTO "projects" ("name", "status", "priority", "manager_id") VALUES ('Security Audit', 'pending', 2, 2);

INSERT INTO "project_tasks" ("project_id", "assigned_to", "title", "effort_hours") VALUES (1, 1, 'Setup Schema', 10);
INSERT INTO "project_tasks" ("project_id", "assigned_to", "title", "effort_hours") VALUES (1, 2, 'Data Import', 20);
INSERT INTO "project_tasks" ("project_id", "assigned_to", "title", "effort_hours") VALUES (2, 3, 'Patch Servers', 15);

ALTER TABLE "employees" RENAME COLUMN "office_room" TO "desk_location";
ALTER TABLE "projects" RENAME COLUMN "tags" TO "category";
ALTER TABLE "departments" RENAME COLUMN "is_active" TO "is_operational";
ALTER TABLE "project_tasks" RENAME COLUMN "completed" TO "is_done";
ALTER TABLE "employees" RENAME COLUMN "phone_number" TO "contact_number";

UPDATE "employees" SET "salary" = "salary" + 5000 WHERE "department_id" = 1;
UPDATE "projects" SET "status" = 'completed' WHERE "id" = 1;
UPDATE "departments" SET "budget" = "budget" * 1.1 WHERE "name" = 'Engineering';

COMMIT;