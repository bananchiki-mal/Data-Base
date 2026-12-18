--
-- PostgreSQL database dump
--

\restrict 7zPNAd4sICVICEff1JYexoWRYCVunTc4GcTeTbGIcXroR4c1tCoAMLBg9sPkdqj

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-18 13:16:20

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE "e.kilyanova";
--
-- TOC entry 5370 (class 1262 OID 73289)
-- Name: e.kilyanova; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE "e.kilyanova" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C';


ALTER DATABASE "e.kilyanova" OWNER TO postgres;

\unrestrict 7zPNAd4sICVICEff1JYexoWRYCVunTc4GcTeTbGIcXroR4c1tCoAMLBg9sPkdqj
\connect "e.kilyanova"
\restrict 7zPNAd4sICVICEff1JYexoWRYCVunTc4GcTeTbGIcXroR4c1tCoAMLBg9sPkdqj

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 2 (class 3079 OID 73290)
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- TOC entry 5371 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 74017)
-- Name: author; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.author (
    author_id bigint NOT NULL,
    last_name text NOT NULL,
    first_name text NOT NULL,
    country text
);


ALTER TABLE public.author OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 74016)
-- Name: author_author_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.author ALTER COLUMN author_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.author_author_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 227 (class 1259 OID 74052)
-- Name: book; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book (
    book_id bigint NOT NULL,
    author_id bigint NOT NULL,
    genre_id bigint NOT NULL,
    publisher_id bigint NOT NULL,
    title text NOT NULL,
    isbn text NOT NULL,
    publish_year integer,
    CONSTRAINT book_publish_year_check CHECK (((publish_year >= 1500) AND (publish_year <= 2026)))
);


ALTER TABLE public.book OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 74051)
-- Name: book_book_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.book ALTER COLUMN book_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.book_book_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 74028)
-- Name: genre; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genre (
    genre_id bigint NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.genre OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 74027)
-- Name: genre_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.genre ALTER COLUMN genre_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.genre_genre_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 74085)
-- Name: loan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loan (
    loan_id bigint NOT NULL,
    book_id bigint NOT NULL,
    reader_id bigint NOT NULL,
    loaned_at date NOT NULL,
    due_date date NOT NULL,
    returned_at date,
    CONSTRAINT ck_loan_dates CHECK ((due_date > loaned_at)),
    CONSTRAINT ck_loan_returned CHECK (((returned_at IS NULL) OR (returned_at >= loaned_at)))
);


ALTER TABLE public.loan OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 74084)
-- Name: loan_loan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.loan ALTER COLUMN loan_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.loan_loan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 74040)
-- Name: publisher; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publisher (
    publisher_id bigint NOT NULL,
    name text NOT NULL,
    city text
);


ALTER TABLE public.publisher OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 74039)
-- Name: publisher_publisher_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.publisher ALTER COLUMN publisher_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.publisher_publisher_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 74069)
-- Name: reader; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reader (
    reader_id bigint NOT NULL,
    last_name text NOT NULL,
    first_name text NOT NULL,
    email text NOT NULL,
    phone text,
    registered_at date DEFAULT CURRENT_DATE NOT NULL
);


ALTER TABLE public.reader OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 74068)
-- Name: reader_reader_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.reader ALTER COLUMN reader_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.reader_reader_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5354 (class 0 OID 74017)
-- Dependencies: 221
-- Data for Name: author; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (1, 'Толстой', 'Лев', 'Россия');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (2, 'Достоевский', 'Федор', 'Россия');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (3, 'Пушкин', 'Александр', 'Россия');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (4, 'Оруэлл', 'Джордж', 'Великобритания');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (5, 'Роулинг', 'Джоан', 'Великобритания');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (6, 'Толкин', 'Джон', 'Великобритания');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (7, 'Хемингуэй', 'Эрнест', 'США');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (8, 'Кинг', 'Стивен', 'США');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (9, 'Маркес', 'Габриэль', 'Колумбия');
INSERT INTO public.author OVERRIDING SYSTEM VALUE VALUES (10, 'Мураками', 'Харуки', 'Япония');


--
-- TOC entry 5360 (class 0 OID 74052)
-- Dependencies: 227
-- Data for Name: book; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, 1, 'Война и мир', '978-5-04-1160001', 1869);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (2, 2, 1, 2, 'Преступление и наказание', '978-5-04-1160002', 1866);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (3, 3, 2, 4, 'Евгений Онегин', '978-5-04-1160003', 1833);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (4, 4, 3, 1, '1984', '978-5-04-1160004', 1949);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (5, 4, 4, 1, 'Скотный двор', '978-5-04-1160005', 1945);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (6, 5, 5, 3, 'Гарри Поттер и философский камень', '978-5-04-1160006', 1997);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (7, 6, 5, 5, 'Властелин колец', '978-5-04-1160007', 1954);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (8, 7, 4, 2, 'Старик и море', '978-5-04-1160008', 1952);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (9, 8, 6, 4, 'Оно', '978-5-04-1160009', 1986);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (10, 8, 6, 4, 'Сияние', '978-5-04-1160010', 1977);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (11, 9, 7, 1, 'Сто лет одиночества', '978-5-04-1160011', 1967);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (12, 10, 1, 3, 'Норвежский лес', '978-5-04-1160012', 1987);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (13, 1, 1, 2, 'Анна Каренина', '978-5-04-1160013', 1877);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (14, 2, 1, 1, 'Идиот', '978-5-04-1160014', 1869);
INSERT INTO public.book OVERRIDING SYSTEM VALUE VALUES (15, 3, 4, 4, 'Капитанская дочка', '978-5-04-1160015', 1836);


--
-- TOC entry 5356 (class 0 OID 74028)
-- Dependencies: 223
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (1, 'Роман');
INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (2, 'Поэзия');
INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (3, 'Антиутопия');
INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (4, 'Повесть');
INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (5, 'Фэнтези');
INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (6, 'Ужасы');
INSERT INTO public.genre OVERRIDING SYSTEM VALUE VALUES (7, 'Магический реализм');


--
-- TOC entry 5364 (class 0 OID 74085)
-- Dependencies: 231
-- Data for Name: loan; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (1, 1, 1, '2024-11-01', '2024-11-15', '2024-11-14');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (2, 2, 1, '2024-11-16', '2024-11-30', '2024-11-29');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (3, 4, 2, '2026-06-05', '2026-06-19', '2026-06-18');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (4, 6, 3, '2024-11-10', '2024-11-24', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (5, 7, 3, '2024-11-12', '2024-11-26', '2024-11-25');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (6, 9, 4, '2024-10-20', '2024-11-03', '2024-11-10');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (7, 11, 5, '2026-03-02', '2026-03-16', '2026-03-15');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (8, 12, 6, '2024-11-18', '2024-12-02', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (9, 1, 6, '2024-10-01', '2024-10-15', '2024-10-14');
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (10, 3, 7, '2026-09-20', '2026-10-04', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (11, 5, 8, '2024-11-21', '2024-12-05', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (12, 8, 9, '2024-11-22', '2024-12-06', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (13, 10, 9, '2024-11-25', '2024-12-09', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (14, 13, 10, '2026-10-15', '2026-10-29', NULL);
INSERT INTO public.loan OVERRIDING SYSTEM VALUE VALUES (15, 14, 10, '2026-10-20', '2026-11-03', NULL);


--
-- TOC entry 5358 (class 0 OID 74040)
-- Dependencies: 225
-- Data for Name: publisher; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.publisher OVERRIDING SYSTEM VALUE VALUES (1, 'АСТ', 'Москва');
INSERT INTO public.publisher OVERRIDING SYSTEM VALUE VALUES (2, 'Эксмо', 'Москва');
INSERT INTO public.publisher OVERRIDING SYSTEM VALUE VALUES (3, 'Питер', 'Санкт-Петербург');
INSERT INTO public.publisher OVERRIDING SYSTEM VALUE VALUES (4, 'Азбука', 'Санкт-Петербург');
INSERT INTO public.publisher OVERRIDING SYSTEM VALUE VALUES (5, 'Азбука-Аттикус', 'Москва');


--
-- TOC entry 5362 (class 0 OID 74069)
-- Dependencies: 229
-- Data for Name: reader; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (1, 'Иванов', 'Иван', 'ivan@mail.ru', '+79001112233', '2024-01-15');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (2, 'Петрова', 'Мария', 'maria@mail.ru', '+79004445566', '2026-05-20');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (3, 'Сидоров', 'Алексей', 'alex@mail.ru', '+79007778899', '2024-03-10');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (4, 'Смирнова', 'Анна', 'anna@mail.ru', '+79001231234', '2023-11-01');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (5, 'Кузнецов', 'Дмитрий', 'dmitry@mail.ru', '+79005675678', '2026-02-14');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (6, 'Попова', 'Елена', 'elena@mail.ru', '+79009099090', '2024-09-05');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (7, 'Васильев', 'Олег', 'oleg@mail.ru', '+79003453456', '2026-08-22');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (8, 'Соколова', 'Татьяна', 'tatiana@mail.ru', '+79007897890', '2024-04-18');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (9, 'Михайлов', 'Сергей', 'sergey@mail.ru', '+79001122334', '2023-12-05');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (10, 'Новикова', 'Ольга', 'olga@mail.ru', '+79004455667', '2026-10-01');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (11, 'Федоров', 'Павел', 'pavel@mail.ru', '+79005553322', '2024-06-11');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (12, 'Егорова', 'Наталья', 'natalia@mail.ru', '+79002224455', '2023-09-27');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (13, 'Андреев', 'Виктор', 'viktor@mail.ru', '+79008887766', '2026-01-15');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (14, 'Максимова', 'Ирина', 'irina@mail.ru', '+79003339900', '2024-12-03');
INSERT INTO public.reader OVERRIDING SYSTEM VALUE VALUES (15, 'Белов', 'Артем', 'artem@mail.ru', '+79006661122', '2023-07-19');


--
-- TOC entry 5372 (class 0 OID 0)
-- Dependencies: 220
-- Name: author_author_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.author_author_id_seq', 10, true);


--
-- TOC entry 5373 (class 0 OID 0)
-- Dependencies: 226
-- Name: book_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.book_book_id_seq', 15, true);


--
-- TOC entry 5374 (class 0 OID 0)
-- Dependencies: 222
-- Name: genre_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genre_genre_id_seq', 7, true);


--
-- TOC entry 5375 (class 0 OID 0)
-- Dependencies: 230
-- Name: loan_loan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loan_loan_id_seq', 15, true);


--
-- TOC entry 5376 (class 0 OID 0)
-- Dependencies: 224
-- Name: publisher_publisher_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publisher_publisher_id_seq', 5, true);


--
-- TOC entry 5377 (class 0 OID 0)
-- Dependencies: 228
-- Name: reader_reader_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reader_reader_id_seq', 15, true);


--
-- TOC entry 5175 (class 2606 OID 74026)
-- Name: author author_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.author
    ADD CONSTRAINT author_pkey PRIMARY KEY (author_id);


--
-- TOC entry 5185 (class 2606 OID 74067)
-- Name: book book_isbn_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT book_isbn_key UNIQUE (isbn);


--
-- TOC entry 5187 (class 2606 OID 74065)
-- Name: book book_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT book_pkey PRIMARY KEY (book_id);


--
-- TOC entry 5196 (class 2606 OID 74123)
-- Name: loan ex_loan_overlap; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT ex_loan_overlap EXCLUDE USING gist (book_id WITH =, daterange(loaned_at, due_date) WITH &&);


--
-- TOC entry 5177 (class 2606 OID 74038)
-- Name: genre genre_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_name_key UNIQUE (name);


--
-- TOC entry 5179 (class 2606 OID 74036)
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (genre_id);


--
-- TOC entry 5200 (class 2606 OID 74096)
-- Name: loan loan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT loan_pkey PRIMARY KEY (loan_id);


--
-- TOC entry 5181 (class 2606 OID 74050)
-- Name: publisher publisher_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publisher
    ADD CONSTRAINT publisher_name_key UNIQUE (name);


--
-- TOC entry 5183 (class 2606 OID 74048)
-- Name: publisher publisher_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publisher
    ADD CONSTRAINT publisher_pkey PRIMARY KEY (publisher_id);


--
-- TOC entry 5192 (class 2606 OID 74083)
-- Name: reader reader_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reader
    ADD CONSTRAINT reader_email_key UNIQUE (email);


--
-- TOC entry 5194 (class 2606 OID 74081)
-- Name: reader reader_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reader
    ADD CONSTRAINT reader_pkey PRIMARY KEY (reader_id);


--
-- TOC entry 5188 (class 1259 OID 74124)
-- Name: idx_book_author; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_book_author ON public.book USING btree (author_id);


--
-- TOC entry 5189 (class 1259 OID 74125)
-- Name: idx_book_genre; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_book_genre ON public.book USING btree (genre_id);


--
-- TOC entry 5190 (class 1259 OID 74126)
-- Name: idx_book_publisher; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_book_publisher ON public.book USING btree (publisher_id);


--
-- TOC entry 5197 (class 1259 OID 74127)
-- Name: idx_loan_book; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_loan_book ON public.loan USING btree (book_id);


--
-- TOC entry 5198 (class 1259 OID 74128)
-- Name: idx_loan_reader; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_loan_reader ON public.loan USING btree (reader_id);


--
-- TOC entry 5201 (class 2606 OID 74097)
-- Name: book fk_book_author; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT fk_book_author FOREIGN KEY (author_id) REFERENCES public.author(author_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5202 (class 2606 OID 74102)
-- Name: book fk_book_genre; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT fk_book_genre FOREIGN KEY (genre_id) REFERENCES public.genre(genre_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5203 (class 2606 OID 74107)
-- Name: book fk_book_publisher; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT fk_book_publisher FOREIGN KEY (publisher_id) REFERENCES public.publisher(publisher_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5204 (class 2606 OID 74112)
-- Name: loan fk_loan_book; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT fk_loan_book FOREIGN KEY (book_id) REFERENCES public.book(book_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5205 (class 2606 OID 74117)
-- Name: loan fk_loan_reader; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT fk_loan_reader FOREIGN KEY (reader_id) REFERENCES public.reader(reader_id) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2026-12-18 13:16:21

--
-- PostgreSQL database dump complete
--

\unrestrict 7zPNAd4sICVICEff1JYexoWRYCVunTc4GcTeTbGIcXroR4c1tCoAMLBg9sPkdqj

