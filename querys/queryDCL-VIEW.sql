CREATE VIEW v_feed_avaliacoes_publicas AS 
SELECT 
    a.nome_anime, 
    u.primeiro_nome, 
    av.nota,
    av.status_progresso
FROM Usuario u
INNER JOIN Avaliacao av ON u.id_usuario = av.id_usuario
INNER JOIN Anime a ON av.id_anime = a.id_anime;
GO

GRANT SELECT ON v_feed_avaliacoes_publicas TO public_api_user;
GO

REVOKE SELECT ON v_feed_avaliacoes_publicas FROM public_api_user;
GO