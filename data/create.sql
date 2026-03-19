CREATE TABLE MotionPicture (
    id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    rating FLOAT CHECK (rating > 0 AND rating < 10),
    production VARCHAR(255),
    budget BIGINT CHECK (budget > 0),
    PRIMARY KEY (id)
);

CREATE TABLE Users (
    email VARCHAR(255) NOT NULL,
    name VARCHAR(255),
    age INT,
    PRIMARY KEY (email)
);

CREATE TABLE Likes (
    uemail VARCHAR(255) NOT NULL,
    mpid INT NOT NULL,
    FOREIGN KEY (uemail)
        REFERENCES Users(email)
        ON DELETE CASCADE,
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    PRIMARY KEY (uemail, mpid)
);

CREATE TABLE Movie (
    mpid INT NOT NULL,
    boxoffice_collection FLOAT CHECK (boxoffice_collection >= 0),
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    PRIMARY KEY (mpid)
);

CREATE TABLE Series (
    mpid INT NOT NULL,
    season_count INT CHECK (season_count >= 1),
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    PRIMARY KEY (mpid)
);

CREATE TABLE People (
    id INT NOT NULL,
    name VARCHAR(255),
    nationality VARCHAR(255),
    dob DATE,
    gender VARCHAR(255),
    PRIMARY KEY (id)
);

CREATE TABLE Role (
    mpid INT NOT NULL,
    pid INT NOT NULL,
    role_name VARCHAR(255) NOT NULL,
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    FOREIGN KEY (pid)
        REFERENCES People(id)
        ON DELETE CASCADE,
    PRIMARY KEY (mpid, pid, role_name)
);

CREATE TABLE Award (
    mpid INT NOT NULL,
    pid INT NOT NULL,
    award_name VARCHAR(255) NOT NULL,
    award_year INT NOT NULL,
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    FOREIGN KEY (pid)
        REFERENCES People(id)
        ON DELETE CASCADE,
    PRIMARY KEY (mpid, pid, award_name, award_year)
);

CREATE TABLE Genre (
    mpid INT NOT NULL,
    genre_name VARCHAR(255) NOT NULL,
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    PRIMARY KEY (mpid, genre_name)
);

CREATE TABLE Location (
    mpid INT NOT NULL,
    zip VARCHAR(255) NOT NULL,
    city VARCHAR(255),
    country VARCHAR(255),
    FOREIGN KEY (mpid)
        REFERENCES MotionPicture(id)
        ON DELETE CASCADE,
    PRIMARY KEY (mpid, zip)
);