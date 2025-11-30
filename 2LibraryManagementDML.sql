INSERT INTO authors (author_name) VALUES ('Джордж Орвелл');
INSERT INTO authors (author_name) VALUES ('Агата Крісті');

INSERT INTO genres (genre_name) VALUES ('Антиутопія');
INSERT INTO genres (genre_name) VALUES ('Детектив');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES ('1984', 1949, 1, 1);
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES ('Вбивство у "Східному експресі"', 1934, 2, 2);
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES ('Колгосп тварин', 1945, 1, 1);

INSERT INTO users (username, email) VALUES ('ivanenk0', 'ivanenko.o@example.com');
INSERT INTO users (username, email) VALUES ('melnyk', 'melnyk.k@example.com');
INSERT INTO users (username, email) VALUES ('petya', 'petrov.a@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (1, 1, '2025-10-01', '2025-10-15');
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (2, 3, '2025-11-20', '2025-11-25');
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (3, 1, '2025-11-28', NULL);
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES (1, 2, '2025-11-20', NULL);
