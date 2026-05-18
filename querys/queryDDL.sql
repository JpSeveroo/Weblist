CREATE TABLE Usuario(
    id_usuario INT PRIMARY KEY,
    primeiro_nome VARCHAR(50),
    segundo_nome VARCHAR(50)
);

CREATE TABLE Contato_email(
    id_email INT PRIMARY KEY,
    email VARCHAR(50),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE Contato_telefone(
    id_telefone INT PRIMARY KEY,
    telefone VARCHAR(20),
    id_usuario INT,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

CREATE TABLE Diretor_chefe(
    nome_diretor VARCHAR(100),
    cpf VARCHAR(50) PRIMARY KEY,
    data_nascimento DATE
);

CREATE TABLE Estudio(
    nome_estudio VARCHAR(100) PRIMARY KEY,
    cpf VARCHAR(50) NOT NULL UNIQUE,
    FOREIGN KEY (cpf) REFERENCES Diretor_chefe(cpf)
);

CREATE TABLE Anime(
    id_anime INT PRIMARY KEY,
    nome_anime VARCHAR(100),
    genero VARCHAR(50),
    data_lancamento DATE,
    nome_estudio VARCHAR(100),
    FOREIGN KEY (nome_estudio) REFERENCES Estudio(nome_estudio)
);

CREATE TABLE Avaliacao(
    status_progresso VARCHAR(20),
    nota DECIMAL(3,1),
    id_anime INT,
    id_usuario INT,
    PRIMARY KEY (id_usuario, id_anime),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    FOREIGN KEY (id_anime) REFERENCES anime(id_anime)
);

