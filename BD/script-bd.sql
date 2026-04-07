create database livro_db;

USE livro_db;

create table Usuarios (
    id_usuario INT primary key auto_increment,
    nome varchar(100) NOT NULL,
    sobrenome varchar(100) NOT NULL,
    email varchar(150) NOT NULL UNIQUE,
    senha varchar(255) NOT NULL
);

INSERT INTO Usuarios (id_usuario ,nome, sobrenome, email, senha) VALUES
('1','João', 'Silva', 'joao.silva@email.com', 'senha123'),
('2','Maria', 'Souza', 'maria.souza@email.com', 'senha123'),
('3','Carlos', 'Oliveira', 'carlos.oliveira@email.com', 'senha123'),
('4','Ana', 'Costa', 'ana.costa@email.com', 'senha123'),
('5','Pedro', 'Santos', 'pedro.santos@email.com', 'senha123'),
('6','Juliana', 'Almeida', 'juliana.almeida@email.com', 'senha123'),
('7','Lucas', 'Ferreira', 'lucas.ferreira@email.com', 'senha123'),
('8','Fernanda', 'Rodrigues', 'fernanda.rodrigues@email.com', 'senha123'),
('9','Bruno', 'Martins', 'bruno.martins@email.com', 'senha123'),
('10','Camila', 'Gomes', 'camila.gomes@email.com', 'senha123'),
('11','Rafael', 'Barbosa', 'rafael.barbosa@email.com', 'senha123'),
('12','Patrícia', 'Ribeiro', 'patricia.ribeiro@email.com', 'senha123'),
('13','Diego', 'Carvalho', 'diego.carvalho@email.com', 'senha123'),
('14','Larissa', 'Teixeira', 'larissa.teixeira@email.com', 'senha123'),
('15','Gustavo', 'Araujo', 'gustavo.araujo@email.com', 'senha123');

-- Tabela Livros

create table Livros(
id_livro INT primary key auto_increment,
titulo varchar(100) NOT NULL,
descricao varchar(100) NOT NULL,
autor varchar(150) NOT NULL
);

INSERT INTO Livros (id_livro, titulo, descricao, autor) VALUES
('1', 'O Código Perdido', 'Um suspense sobre segredos antigos escondidos em uma biblioteca misteriosa.', 'Ricardo Almeida'),
('2', 'A Última Fronteira', 'Uma jornada espacial em busca de um novo planeta habitável.', 'Mariana Torres'),
('3', 'Sombras do Passado', 'Um detetive investiga crimes ligados ao seu próprio passado.', 'Carlos Henrique'),
('4', 'Além do Horizonte', 'Uma história inspiradora sobre superação e autoconhecimento.', 'Fernanda Lima'),
('5', 'O Jardim Secreto das Estrelas', 'Fantasia sobre um mundo escondido entre constelações.', 'Juliana Castro'),
('6', 'Memórias de Inverno', 'Romance ambientado em uma pequena cidade coberta de neve.', 'Patrícia Gomes'),
('7', 'A Revolução das Máquinas', 'Ficção científica sobre inteligência artificial e humanidade.', 'Bruno Martins'),
('8', 'Entre Dois Mundos', 'Uma jovem descobre que pode viajar entre dimensões.', 'Camila Rocha'),
('9', 'O Despertar do Guerreiro', 'Fantasia épica sobre reinos em guerra.', 'Lucas Ferreira'),
('10', 'Segredos da Mente Milionária', 'Livro sobre desenvolvimento pessoal e educação financeira.', 'Rafael Souza'),
('11', 'A Ilha do Mistério', 'Um grupo de amigos enfrenta desafios em uma ilha desconhecida.', 'Ana Beatriz'),
('12', 'Caminhos da Liberdade', 'Drama histórico sobre luta e resistência.', 'Diego Carvalho'),
('13', 'No Silêncio da Noite', 'Thriller psicológico cheio de reviravoltas.', 'Larissa Teixeira'),
('14', 'O Poder do Hábito Diário', 'Guia prático para mudança de hábitos.', 'Gustavo Araujo'),
('15', 'Crônicas de Eldoria', 'Primeiro volume de uma saga fantástica cheia de magia.', 'Mariana Oliveira');

CREATE TABLE Estoque (
    id_estoque INT PRIMARY KEY AUTO_INCREMENT,
    id_livro INT, 
    quantidade_atual INT NOT NULL, 
    FOREIGN KEY (id_livro) REFERENCES Livros(id_livro)
);

INSERT INTO Estoque (id_livro, quantidade_atual) VALUES
(1, 10),
(2, 5),
(3, 20),
(4, 15),
(5, 8),
(6, 12),
(7, 7),
(8, 30),
(9, 18),
(10, 25);

CREATE TABLE Log_movimentacao_estoque (
    id_movimentacao INT PRIMARY KEY AUTO_INCREMENT,
    data_movimentacao DATE NOT NULL,
    tipo VARCHAR(100) NOT NULL, 
    quantidade INT NOT NULL,
    id_usuario INT, 
    id_livro INT,   
    FOREIGN KEY (id_usuario) REFERENCES Usuarios(id_usuario),
    FOREIGN KEY (id_livro) REFERENCES Livros(id_livro)
);

INSERT INTO Log_movimentacao_estoque 
(data_movimentacao, tipo, quantidade, id_usuario, id_livro) 
VALUES
('2026-01-05', 'Entrada', 10, 1, 1),
('2026-01-06', 'Saída', 2, 2, 1),
('2026-01-07', 'Entrada', 15, 1, 2),
('2026-01-08', 'Saída', 3, 3, 2),
('2026-01-09', 'Entrada', 20, 2, 3),
('2026-01-10', 'Saída', 5, 4, 3),
('2026-01-11', 'Entrada', 8, 1, 4),
('2026-01-12', 'Saída', 4, 5, 4),
('2026-01-13', 'Entrada', 12, 3, 5),
('2026-01-14', 'Saída', 6, 2, 5);