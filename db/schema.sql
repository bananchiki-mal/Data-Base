CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE author (
    author_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name text NOT NULL,
    first_name text NOT NULL,
    country text
);

CREATE TABLE genre (
    genre_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text UNIQUE NOT NULL
);

CREATE TABLE publisher (
    publisher_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text UNIQUE NOT NULL,
    city text
);

CREATE TABLE book (
    book_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    author_id bigint NOT NULL,
    genre_id bigint NOT NULL,
    publisher_id bigint NOT NULL,
    title text NOT NULL,
    isbn text UNIQUE NOT NULL,
    publish_year integer CHECK (publish_year BETWEEN 1500 AND 2026)
);

CREATE TABLE reader (
    reader_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name text NOT NULL,
    first_name text NOT NULL,
    email text UNIQUE NOT NULL,
    phone text,
    registered_at date NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE loan (
    loan_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id bigint NOT NULL,
    reader_id bigint NOT NULL,
    loaned_at date NOT NULL,
    due_date date NOT NULL,
    returned_at date,
    CONSTRAINT ck_loan_dates CHECK (due_date > loaned_at),
    CONSTRAINT ck_loan_returned CHECK (returned_at IS NULL OR returned_at >= loaned_at)
);

ALTER TABLE book ADD CONSTRAINT fk_book_author FOREIGN KEY (author_id) REFERENCES author(author_id) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE book ADD CONSTRAINT fk_book_genre FOREIGN KEY (genre_id) REFERENCES genre(genre_id) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE book ADD CONSTRAINT fk_book_publisher FOREIGN KEY (publisher_id) REFERENCES publisher(publisher_id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE loan ADD CONSTRAINT fk_loan_book FOREIGN KEY (book_id) REFERENCES book(book_id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE loan ADD CONSTRAINT fk_loan_reader FOREIGN KEY (reader_id) REFERENCES reader(reader_id) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE loan ADD CONSTRAINT ex_loan_overlap EXCLUDE USING gist (
    book_id WITH =,
    daterange(loaned_at, due_date) WITH &&
);

CREATE INDEX idx_book_author ON book(author_id);
CREATE INDEX idx_book_genre ON book(genre_id);
CREATE INDEX idx_book_publisher ON book(publisher_id);
CREATE INDEX idx_loan_book ON loan(book_id);
CREATE INDEX idx_loan_reader ON loan(reader_id);

