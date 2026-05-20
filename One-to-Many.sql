--1)Create a categories table: id PK AUTOINCREMENT, title TEXT UNIQUE NOT NULL.
CREATE TABLE categories(
id INTEGER PRIMARY KEY AUTOINCREMENT,
title TEXT UNIQUE NOT NULL
);

--2)Create a posts table: id PK AUTOINCREMENT, category_id FK (NOT NULL), title TEXT, views INTEGER DEFAULT 0. Use ON DELETE RESTRICT.
CREATE TABLE posts(
id INTEGER PRIMARY KEY AUTOINCREMENT,
category_id NOT NULL,
title TEXT,
views INTEGER DEFAULT 0,
FOREIGN KEY (category_id) REFERENCES categories(id)
  ON DELETE RESTRICT
);

--3)Insert 3 categories and at least 5 posts spread across the categories.
INSERT INTO categories (title)
VALUES ('Technology'),
('Lifestyle'),
('Finance');


INSERT INTO posts (category_id, title, views) VALUES 
(1, 'The Future of AI in 2026', 150),
(1, 'Top 10 Markdown Tips', 45),
(2, 'How to Start a Morning Routine', 320),
(2, 'Minimalist Packing Guide', 85),
(3, 'Understanding Index Funds', 210);

--4)Query: list all posts with their category title using INNER JOIN.
SELECT 
c.title AS category,
p.title AS post
FROM posts p
INNER JOIN categories c ON p.category_id=c.id;

--5)Query: count posts per category, show categories with 0 posts too (use LEFT JOIN + GROUP BY).
SELECT 
c.title AS category,
count(p.id) AS post_count

FROM categories c
LEFT JOIN posts p ON p.category_id=c.id
GROUP BY c.id ;

--6)Query: find the category with the highest total views using GROUP BY + ORDER BY + LIMIT 1.
SELECT 
c.title AS category,
SUM (p.views) AS total_views

FROM categories c
LEFT JOIN posts p ON p.category_id=c.id
GROUP BY c.id
ORDER BY  total_views  DESC LIMIT 1;
