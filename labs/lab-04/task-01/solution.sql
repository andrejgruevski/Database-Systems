--STAGE (stage_id, name, capacity)
CREATE TABLE STAGE(
    stage_id INT PRIMARY KEY,
    name TEXT,
    capacity INT
);

--CREW_MEMBER (crew_id, stage_id*, full_name, phone)
CREATE TABLE CREW_MEMBER (
    crew_id INT PRIMARY KEY,
    stage_id INT,
    full_name TEXT,
    phone TEXT,
    FOREIGN KEY (stage_id) REFERENCES STAGE (stage_id) ON DELETE SET NULL ON UPDATE CASCADE
);

--SOUND_ENGINEER (crew_id*, specialty, certificate_no)
CREATE TABLE SOUND_ENGINEER(
    crew_id INT PRIMARY KEY,
    specialty TEXT NOT NULL,
    certificate_no TEXT UNIQUE,
    FOREIGN KEY (crew_id) REFERENCES CREW_MEMBER (crew_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

--LIGHTING_TECHNICIAN (crew_id*, experience_level)
CREATE TABLE LIGHTING_TECHNICIAN (
    crew_id INT PRIMARY KEY,
    experience_level TEXT DEFAULT 'JUNIOR',
    CHECK (experience_level IN ('JUNIOR', 'SENIOR', 'LEAD'))
    FOREIGN KEY (crew_id) REFERENCES CREW_MEMBER (crew_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

--ARTIST (artist_id, stage_name, genre, country)
CREATE TABLE ARTIST (
    artist_id INT PRIMARY KEY,
    stage_name TEXT CHECK (length(stage_name)<= 50),
    genre TEXT,
    country TEXT DEFAULT 'Unknown'
);

--BAND_MEMBER (artist_id*, member_no, full_name, instrument)
CREATE TABLE BAND_MEMBER (
    artist_id INT,
    member_no INT,
    full_name TEXT,
    instrument TEXT,
    PRIMARY KEY (artist_id, member_no),
    FOREIGN KEY (artist_id) REFERENCES ARTIST (artist_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK (instrument IN ('VOCALS', 'GUITAR', 'BASS', 'DRUMS', 'KEYBOARDS', 'DJ', 'OTHER'))
);

--PERFORMANCE (engineer_id*, technician_id*, artist_id*, start_time, duration)
CREATE TABLE PERFORMANCE (
    engineer_id INT,
    technician_id INT,
    artist_id INT,
    start_time TEXT NOT NULL CHECK(start_time >= '16:00'),
    duration INT CHECK(duration BETWEEN 20 AND 120),
    PRIMARY KEY (engineer_id, technician_id, artist_id),
    FOREIGN KEY (engineer_id) REFERENCES SOUND_ENGINEER(crew_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (technician_id) REFERENCES LIGHTING_TECHNICIAN(crew_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (artist_id) REFERENCES ARTIST(artist_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

--SOUNDCHECK (engineer_id*, artist_id*, check_date, rating)
CREATE TABLE SOUNDCHECK (
    engineer_id INT DEFAULT -1,
    artist_id INT,
    check_date TEXT,
    rating INT,
    PRIMARY KEY (engineer_id, artist_id, check_date),
    FOREIGN KEY (engineer_id) REFERENCES SOUND_ENGINEER(crew_id) ON DELETE SET DEFAULT ON UPDATE CASCADE,
    FOREIGN KEY (artist_id) REFERENCES ARTIST(artist_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK (check_date BETWEEN '2027-07-08' AND '2027-07-11')
);

--SOUNDCHECK_EQUIPMENT (engineer_id*, artist_id*, check_date*, equipment, quantity, supplier)
CREATE TABLE SOUNDCHECK_EQUIPMENT (
    engineer_id INT,
    artist_id INT,
    check_date TEXT,
    equipment TEXT,
    quantity INT,
    supplier TEXT,
    PRIMARY KEY (engineer_id, artist_id, check_date, equipment),
    FOREIGN KEY (engineer_id, artist_id, check_date) REFERENCES SOUNDCHECK(engineer_id, artist_id, check_date) ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK ((equipment NOT LIKE '%wireless%' OR quantity <= 8) AND (equipment NOT LIKE '%monitor%' OR quantity % 2 = 0))
);
