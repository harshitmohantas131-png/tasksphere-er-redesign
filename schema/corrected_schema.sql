-- =========================
-- USERS TABLE
-- =========================
CREATE TABLE Users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- =========================
-- PROJECTS TABLE
-- =========================
CREATE TABLE Projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INT NOT NULL,

    CONSTRAINT fk_project_owner
        FOREIGN KEY (owner_id)
        REFERENCES Users(id)
        ON DELETE CASCADE
);

-- =========================
-- TASKS TABLE
-- =========================
CREATE TABLE Tasks (
    id SERIAL PRIMARY KEY,
    task_name VARCHAR(100) NOT NULL,
    project_id INT NOT NULL,
    assigned_user_id INT,
    status VARCHAR(50) DEFAULT 'Pending',

    CONSTRAINT fk_task_project
        FOREIGN KEY (project_id)
        REFERENCES Projects(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_task_user
        FOREIGN KEY (assigned_user_id)
        REFERENCES Users(id)
        ON DELETE SET NULL
);

-- =========================
-- USER PROJECTS TABLE
-- MANY-TO-MANY RELATION
-- =========================
CREATE TABLE UserProjects (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    project_id INT NOT NULL,

    CONSTRAINT fk_userprojects_user
        FOREIGN KEY (user_id)
        REFERENCES Users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_userprojects_project
        FOREIGN KEY (project_id)
        REFERENCES Projects(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_user_project
        UNIQUE(user_id, project_id)
);