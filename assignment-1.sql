-- IPL Database Schema (Fixture + Results)

CREATE TABLE teams (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(100) UNIQUE NOT NULL
);

-- 2. PLAYERS TABLE
CREATE TABLE players (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    player_name VARCHAR(100) NOT NULL,
    team_id INT,
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

-- 3. VENUES TABLE
CREATE TABLE venues (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(150) NOT NULL,
    city VARCHAR(100)
);

-- 4. MATCHES TABLE
CREATE TABLE matches (
    match_id INT PRIMARY KEY AUTO_INCREMENT,
    match_date DATE NOT NULL,
    venue_id INT,
    team1_id INT,
    team2_id INT,
    captain1_id INT,
    captain2_id INT,
    toss_winner_id INT,
    match_winner_id INT,

    FOREIGN KEY (venue_id) REFERENCES venues(venue_id),
    FOREIGN KEY (team1_id) REFERENCES teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES teams(team_id),
    FOREIGN KEY (captain1_id) REFERENCES players(player_id),
    FOREIGN KEY (captain2_id) REFERENCES players(player_id),
    FOREIGN KEY (toss_winner_id) REFERENCES teams(team_id),
    FOREIGN KEY (match_winner_id) REFERENCES teams(team_id)
);

-- SAMPLE INSERT DATA

-- Teams
INSERT INTO teams (team_name) VALUES 
('CSK'), ('MI'), ('RCB');

-- Players (Captains)
INSERT INTO players (player_name, team_id) VALUES
('MS Dhoni', 1),
('Rohit Sharma', 2),
('Faf du Plessis', 3);

-- Venues
INSERT INTO venues (venue_name, city) VALUES
('Wankhede Stadium', 'Mumbai'),
('Chepauk Stadium', 'Chennai');

-- Match
INSERT INTO matches (
    match_date, venue_id, team1_id, team2_id,
    captain1_id, captain2_id,
    toss_winner_id, match_winner_id
) VALUES (
    '2027-04-01', 1, 1, 2,
    1, 2,
    2, 1
);

-- Get full match details
SELECT 
    m.match_id,
    m.match_date,
    v.venue_name,
    t1.team_name AS team1,
    t2.team_name AS team2,
    p1.player_name AS captain1,
    p2.player_name AS captain2,
    tw.team_name AS toss_winner,
    mw.team_name AS match_winner
FROM matches m
JOIN venues v ON m.venue_id = v.venue_id
JOIN teams t1 ON m.team1_id = t1.team_id
JOIN teams t2 ON m.team2_id = t2.team_id
JOIN players p1 ON m.captain1_id = p1.player_id
JOIN players p2 ON m.captain2_id = p2.player_id
JOIN teams tw ON m.toss_winner_id = tw.team_id
JOIN teams mw ON m.match_winner_id = mw.team_id;
