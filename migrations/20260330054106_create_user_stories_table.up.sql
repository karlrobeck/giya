-- Create user_stories table
CREATE TABLE IF NOT EXISTS user_stories (
    code TEXT PRIMARY KEY NOT NULL,
    project_code TEXT NOT NULL,
    scenario_code TEXT NOT NULL,
    requirement_code TEXT,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    acceptance_criteria TEXT,
    status TEXT NOT NULL CHECK (status IN ('Backlog', 'In Progress', 'In Review', 'Done', 'Cancelled')),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    UNIQUE(code),
    FOREIGN KEY (project_code) REFERENCES projects(code) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (scenario_code) REFERENCES user_scenarios(code) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (requirement_code) REFERENCES requirements(code) ON DELETE SET NULL ON UPDATE CASCADE
);

-- Create indexes for efficient querying
CREATE INDEX idx_user_stories_project_code ON user_stories(project_code) WHERE deleted_at IS NULL;
CREATE INDEX idx_user_stories_scenario_code ON user_stories(scenario_code) WHERE deleted_at IS NULL;
CREATE INDEX idx_user_stories_requirement_code ON user_stories(requirement_code) WHERE deleted_at IS NULL;
CREATE INDEX idx_user_stories_status ON user_stories(status) WHERE deleted_at IS NULL;
-- Composite indexes for common query patterns
CREATE INDEX idx_user_stories_project_status ON user_stories(project_code, status) WHERE deleted_at IS NULL;
CREATE INDEX idx_user_stories_scenario_status ON user_stories(scenario_code, status) WHERE deleted_at IS NULL;
