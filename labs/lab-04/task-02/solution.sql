CREATE TABLE PERSONNEL (
    person_id INT PRIMARY KEY,
    full_name TEXT,
    phone TEXT
);

CREATE TABLE COACH (
    person_id INT PRIMARY KEY,
    license_level TEXT CHECK (license_level IN ('C', 'B', 'A')),
    FOREIGN KEY (person_id) REFERENCES PERSONNEL(person_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE REFEREE (
    person_id INT PRIMARY KEY,
    referee_category TEXT,
    FOREIGN KEY (person_id) REFERENCES PERSONNEL(person_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE TEAM (
    team_id INT PRIMARY KEY,
    coach_id INT UNIQUE,
    school_name TEXT NOT NULL,
    city TEXT,
    FOREIGN KEY (coach_id) REFERENCES COACH(person_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE TEAM_COLOR (
    team_id INT,
    color TEXT CHECK (color IN ('RED', 'BLUE', 'GREEN', 'YELLOW', 'WHITE', 'BLACK')),
    PRIMARY KEY (team_id, color),
    FOREIGN KEY (team_id) REFERENCES TEAM(team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE PLAYER (
    team_id INT,
    jersey_no INT CHECK (jersey_no BETWEEN 1 AND 99),
    full_name TEXT,
    birth_date TEXT,
    position TEXT DEFAULT 'MIDFIELDER'
        CHECK (position IN ('GOALKEEPER', 'DEFENDER', 'MIDFIELDER', 'FORWARD')),
    PRIMARY KEY (team_id, jersey_no),
    FOREIGN KEY (team_id) REFERENCES TEAM(team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE GAME (
    game_id INT PRIMARY KEY,
    home_team_id INT NOT NULL,
    away_team_id INT NOT NULL,
    referee_id INT,
    game_date TEXT CHECK (game_date BETWEEN '2027-03-01' AND '2027-05-31'),
    home_goals INT DEFAULT 0 CHECK (home_goals >= 0),
    away_goals INT DEFAULT 0 CHECK (away_goals >= 0),
    CHECK (home_team_id <> away_team_id),
    FOREIGN KEY (home_team_id) REFERENCES TEAM(team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (away_team_id) REFERENCES TEAM(team_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (referee_id) REFERENCES REFEREE(person_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE GOAL (
    team_id INT,
    jersey_no INT,
    game_id INT,
    minute INT CHECK (minute BETWEEN 1 AND 90),
    PRIMARY KEY (team_id, jersey_no, game_id, minute),
    FOREIGN KEY (team_id, jersey_no) REFERENCES PLAYER(team_id, jersey_no)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (game_id) REFERENCES GAME(game_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);