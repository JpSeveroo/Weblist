
INSERT INTO Diretor_chefe(nome_diretor, cpf, data_nascimento) 
VALUES 
    ('Masao Maruyama', '111.111.111-11', '1941-08-14'),
    ('Manabu Otsuka', '222.222.222-22', '1980-05-10'),
    ('Hiroshi Hasegawa', '333.333.333-33', '1975-01-01'),
    ('George Wada', '444.444.444-44', '1978-10-15'),
    ('Katsuhiro Takagi', '555.555.555-55', '1957-11-20'),
    ('Hikaru Kondo', '666.666.666-66', '1969-02-12'),
    ('Masahiko Minami', '777.777.777-77', '1961-08-01'),
    ('Gaku Iwasa', '888.888.888-88', '1974-04-18');

INSERT INTO Estudio(nome_estudio, cpf) 
VALUES 
    ('MadHouse', '111.111.111-11'),
    ('Mappa', '222.222.222-22'),
    ('Studio Deen', '333.333.333-33'),
    ('Wit Studio', '444.444.444-44'),
    ('Toei Animation', '555.555.555-55'),
    ('Ufotable', '666.666.666-66'),
    ('Bones', '777.777.777-77'),
    ('White Fox', '888.888.888-88');

INSERT INTO Usuario(id_usuario, primeiro_nome, segundo_nome)
VALUES
    (1,'Rael','Serafin'), 
    (2,'Samuel','Silva'), 
    (3,'Alice','Uwu'), 
    (4,'Joao','Severo'),
    (5,'Estevao','Ferreira');

INSERT INTO Contato_telefone(id_telefone, telefone,id_usuario)
VALUES 
    (1,'(87)981704378',5),
    (2,'(87)988724378',4),
    (3,'(87)982724378',2),
    (4,'(87)980724378',5),
    (5,'(87)981724308',1),
    (6,'(87)981725378',3),
    (7,'(87)981724378',3),
    (8,'(87)981734378',5);

INSERT INTO Anime(id_anime, nome_anime, genero, data_lancamento, nome_estudio)
VALUES
    (1, 'Konosuba', 'Comedia', '2016-01-14', 'Studio Deen'),
    (2, 'Attack on Titan', 'Acao', '2013-04-07', 'Wit Studio'),
    (3, 'Death Note', 'Suspense', '2006-10-04', 'Mappa'),
    (4, 'One Piece', 'Aventura', '1999-10-20', 'Toei Animation'),
    (5, 'Demon Slayer', 'Acao', '2019-04-06', 'Ufotable'),
    (6, 'Jujutsu Kaisen', 'Sobrenatural', '2020-10-03', 'Mappa'),
    (7, 'Fullmetal Alchemist Brotherhood', 'Fantasia', '2009-04-05', 'Bones'),
    (8, 'Steins Gate', 'Ficcao Cientifica', '2011-04-06', 'White Fox');

INSERT INTO Avaliacao(nota, id_anime,id_usuario) 
VALUES
    (5,2,4),
    (9.5,1,4),
    (10,4,4),
    (10,6,1),
    (7.8,8,2),
    (10,7,2),
    (8.8,5,3),
    (7.5,3,5);

BEGIN TRANSACTION;

DELETE FROM Avaliacao WHERE id_usuario = 5;
DELETE FROM Contato_telefone WHERE id_usuario = 5;
DELETE FROM Usuario WHERE id_usuario = 5;

COMMIT;

BEGIN TRANSACTION;
UPDATE Anime 
SET nome_estudio = 'MadHouse' 
WHERE nome_anime = 'Death Note';

COMMIT;