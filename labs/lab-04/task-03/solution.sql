CREATE TABLE CINEMA (
    cinema_id INT PRIMARY KEY,
    name TEXT,
    city TEXT
);

CREATE TABLE HALL (
    cinema_id INT,
    hall_no INT,
    hall_type TEXT DEFAULT '2D' CHECK (hall_type IN ('2D', '3D', 'IMAX')),
    PRIMARY KEY (cinema_id, hall_no),
    FOREIGN KEY (cinema_id) REFERENCES CINEMA(cinema_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE SEAT (
    cinema_id INT,
    hall_no INT,
    seat_no INT,
    seat_row TEXT CHECK (length(seat_row) = 1 AND seat_row GLOB '[A-P]'),
    seat_type TEXT CHECK (seat_type IN ('STANDARD', 'VIP', 'WHEELCHAIR')),
    PRIMARY KEY (cinema_id, hall_no, seat_no),
    FOREIGN KEY (cinema_id, hall_no) REFERENCES HALL(cinema_id, hall_no)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE MOVIE (
    movie_id INT PRIMARY KEY,
    title TEXT NOT NULL CHECK (length(title) <= 80),
    release_year INT,
    duration_min INT CHECK (duration_min BETWEEN 60 AND 240),
    age_rating INT CHECK (age_rating IN (0, 7, 12, 16, 18))
);

CREATE TABLE MOVIE_LANGUAGE (
    movie_id INT,
    language TEXT CHECK (length(language) = 2),
    PRIMARY KEY (movie_id, language),
    FOREIGN KEY (movie_id) REFERENCES MOVIE(movie_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE ANIMATED (
    movie_id INT PRIMARY KEY,
    studio TEXT NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES MOVIE(movie_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE DOCUMENTARY (
    movie_id INT PRIMARY KEY,
    topic TEXT,
    FOREIGN KEY (movie_id) REFERENCES MOVIE(movie_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE SCREENING (
    movie_id INT DEFAULT -1,
    cinema_id INT,
    hall_no INT,
    screening_date TEXT,
    start_time TEXT CHECK (start_time BETWEEN '10:00' AND '23:30'),
    ticket_price INT CHECK (ticket_price BETWEEN 150 AND 600),
    PRIMARY KEY (movie_id, cinema_id, hall_no, screening_date, start_time),
    FOREIGN KEY (movie_id) REFERENCES MOVIE(movie_id)
        ON DELETE SET DEFAULT ON UPDATE CASCADE,
    FOREIGN KEY (cinema_id, hall_no) REFERENCES HALL(cinema_id, hall_no)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CHECK (start_time < '22:00' OR ticket_price <= 300)
);