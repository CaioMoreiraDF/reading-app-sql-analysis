-- Consultas das tarefas (PostgreSQL) - banco de dados de um aplicativo de leitura
-- Tabelas: books, authors, publishers, ratings, reviews

-- 3.1 Livros publicados após 1º de janeiro de 2000
SELECT
    'Publicados após 01-01-2000' AS Livros,
    COUNT(*) AS qtd
FROM books
WHERE publication_date > '2000-01-01'
UNION ALL
SELECT
    'Publicados em 01-01-2000',
    COUNT(*)
FROM books
WHERE publication_date = '2000-01-01';

-- 3.2 Quantidade de resenhas e nota média por livro
SELECT
    r.book_id,
    COALESCE(ct_re.qtd_resenhas, 0) AS qtd_resenhas,
    ROUND(AVG(r.rating), 2) AS nota_media
FROM ratings AS r
LEFT JOIN (SELECT
    book_id,
    COUNT(review_id) AS qtd_resenhas
FROM reviews
GROUP BY book_id
ORDER BY book_id) AS ct_re ON r.book_id = ct_re.book_id
GROUP BY r.book_id, ct_re.qtd_resenhas
ORDER BY r.book_id;

-- 3.2 (complemento) Valores extremos de resenhas e notas por livro
SELECT
    MAX(qtd_resenhas) AS qtd_max_resenhas,
    MIN(COALESCE(qtd_resenhas, 0)) AS qtd_min_resenhas,
    MAX(nota_media) AS nota_maxima,
    MIN(nota_media) AS nota_minima
FROM (SELECT
    r.book_id,
    count_review.qtd_resenhas,
    ROUND(AVG(r.rating), 2) AS nota_media
FROM ratings AS r
LEFT JOIN (SELECT
    book_id,
    COUNT(review_id) AS qtd_resenhas
FROM reviews
GROUP BY book_id
ORDER BY book_id) AS count_review ON r.book_id = count_review.book_id
GROUP BY r.book_id, count_review.qtd_resenhas
ORDER BY r.book_id) AS filter;

-- 3.3 Editora com mais livros acima de 50 páginas
SELECT
    p.publisher_id,
    p.publisher AS editora,
    COUNT(b.book_id) AS qtd
FROM publishers AS p
INNER JOIN books AS b ON p.publisher_id = b.publisher_id
WHERE b.num_pages > 50
GROUP BY p.publisher_id, p.publisher
ORDER BY qtd DESC
LIMIT 5;

-- 3.4 Autor com a nota média mais alta (livros com pelo menos 50 avaliações)
SELECT
    b.author_id,
    a.author,
    COUNT(DISTINCT(b.book_id)) AS qtd_livros,
    COUNT(r.rating_id) AS qtd_avaliacoes,
    ROUND(AVG(r.rating), 2) AS nota_media
FROM (SELECT
    book_id
FROM ratings
GROUP BY book_id
HAVING COUNT(rating_id) >= 50) AS filtrados
JOIN books AS b ON filtrados.book_id = b.book_id
JOIN authors AS a ON b.author_id = a.author_id
JOIN ratings AS r ON b.book_id = r.book_id
GROUP BY b.author_id, a.author
ORDER BY AVG(r.rating) DESC
LIMIT 5;

-- 3.5 Média de resenhas entre os usuários mais ativos
SELECT
    COUNT(*) AS qtd_usuarios,
    ROUND(AVG(total.qtd_reviews), 2) AS media_resenhas
FROM (SELECT
    r.username,
    COUNT(r.review_id) AS qtd_reviews
FROM (SELECT
    username
FROM ratings
GROUP BY username
HAVING COUNT(book_id) > 50) AS filtrados
JOIN reviews AS r ON filtrados.username = r.username
GROUP BY r.username) AS total;
