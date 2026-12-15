-- Топ 5 самых старых книг в библиотеке
SELECT title, publish_year
FROM book
ORDER BY publish_year ASC
LIMIT 5;

-- Выборка всех книг с жанром «Роман», отсортированных по названию

SELECT b.title, b.publish_year, g.name AS genre
FROM book b
JOIN genre g ON b.genre_id = g.genre_id
WHERE g.name = 'Роман'
ORDER BY b.title;

-- Вывод уникальных стран авторов

SELECT DISTINCT country 
FROM author
WHERE country IS NOT NULL 
ORDER BY country;

-- Список читателей, зарегистрированных в 2026

SELECT last_name, first_name, email, registered_at
FROM reader
WHERE extract(year FROM registered_at) = 2026
ORDER BY registered_at;

-- Вывести название книги и ФИО её автора

SELECT b.title, a.last_name, a.first_name
FROM book b
JOIN author a ON b.author_id = a.author_id
ORDER BY a.last_name, b.title;

-- Вывести всех  читателей и количеством взятых ими книг

SELECT r.last_name, r.first_name, count(l.loan_id) AS books_taken
FROM reader r
LEFT JOIN loan l ON r.reader_id = l.reader_id
GROUP BY r.reader_id, r.last_name, r.first_name
ORDER BY books_taken DESC;

-- Вывести список книг, которые сейчас находятся на руках и ФИО читателей

SELECT b.title, r.last_name, r.first_name, l.loaned_at, l.due_date
FROM loan l
JOIN book b ON l.book_id = b.book_id
JOIN reader r ON l.reader_id = r.reader_id
WHERE l.returned_at IS NULL
ORDER BY l.due_date;

-- Рейтинг авторов по количеству книг в библиотеке

SELECT a.last_name, a.first_name, count(b.book_id) AS books_count,
       rank() OVER (ORDER BY count(b.book_id) DESC) AS place
FROM author a
JOIN book b ON a.author_id = b.author_id
GROUP BY a.author_id, a.last_name, a.first_name
ORDER BY place;

-- Для каждой книги вывести количество раз, которое её брали

SELECT b.title, 
       (SELECT count(*) FROM loan l WHERE l.book_id = b.book_id) AS total_loans
FROM book b
ORDER BY total_loans DESC, b.title;

-- Вывести читателей, которые вернули книгу позже срока и размер штрафа

SELECT r.last_name, r.first_name, b.title,
       (l.returned_at - l.due_date) AS days_late,
       CASE 
           WHEN (l.returned_at - l.due_date) <= 3 THEN 50
           ELSE 100
       END AS fine_rub
FROM loan l
JOIN reader r ON l.reader_id = r.reader_id
JOIN book b ON l.book_id = b.book_id
WHERE l.returned_at > l.due_date
ORDER BY days_late DESC;

-- Проверка индексов

EXPLAIN ANALYZE SELECT title FROM book WHERE author_id = 1;
EXPLAIN ANALYZE SELECT loan_id FROM loan WHERE book_id = 5;
EXPLAIN ANALYZE SELECT loan_id FROM loan WHERE reader_id = 2;
EXPLAIN ANALYZE SELECT title FROM book WHERE genre_id = 1;
EXPLAIN ANALYZE SELECT title FROM book WHERE publisher_id = 1;





