SELECT 
    a.nome_anime,
    a.data_lancamento, 
    a.nome_estudio 
FROM Anime a

ORDER BY a.data_lancamento DESC;

SELECT a.nome_estudio, COUNT(a.id_anime)
AS total_animes
FROM Anime a
GROUP BY a.nome_estudio HAVING COUNT(a.id_anime) > 2;

SELECT u.primeiro_nome, u.segundo_nome FROM Usuario u
INNER JOIN Avaliacao av ON u.id_usuario = av.id_usuario
INNER JOIN Anime a ON av.id_anime = a.id_anime
WHERE a.data_lancamento = (
    SELECT MIN(data_lancamento) FROM ANIME
);