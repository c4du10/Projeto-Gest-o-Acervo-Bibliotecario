create database Livro_bd;
use Livro_bd;

create table usuarios
(
id_usuario int primary key auto_increment,
nome varchar(100) not null,
sobrenome varchar(100) not null,
email varchar (150) not null unique,
senha varchar (255) not null
);

-- Atividade 1 

create table livros
(
id_livros int primary key auto_increment,
titulo varchar (150) not null,
descricao varchar (255) not null,
autor varchar (150) not null
);

create table estoque
(
id_estoque int primary key auto_increment,
id_livros int not null,
quantidade_atual int not null default 0,
constraint fk_estoque_livro
    foreign key (id_livros) references livros(id_livros)
    on delete cascade
);

create table log_movimentacao_estoque
(
id_movimentacao int primary key auto_increment,
data_movimentacao date not null,
tipo varchar (100) not null,
quantidade int not null,
id_usuario int not null,
id_livros int not null,
constraint fk_log_livros
    foreign key (id_livros) references livros(id_livros)
    on delete cascade,
constraint fk_log_usuario
    foreign key (id_usuario) references usuarios(id_usuario)
    on delete restrict
);

-- Atividade 2

INSERT INTO usuarios (nome, sobrenome, email, senha) VALUES
('Ana', 'Lemes', 'ana@email.com', 'senha123'),
('Lorenzo', 'Oliveira', 'lorenzo@email.com', 'oliver123'),
('Cauã', 'Munhoz', 'caua@email.com', 'caua123'),
('Victor', 'Augusto', 'victor@email.com', 'victor123'),
('Eduardo', 'Teixeira', 'eduardo@email.com', 'edu123'),
('Guilherme', 'Petrenis', 'petrenis@email.com', 'gui123'),
('Guilherme Calori', 'Rocha', 'guilherme@email.com', 'calori123'),
('Hugo', 'Cristiano', 'hugo@email.com', 'hugobarber'),
('Alexandre', 'Alves', 'ale@email.com', 'ale123'),
('João', 'Álvares', 'joao@email.com', 'joao123'),
('José', 'Gabriel', 'jose@email.com', 'jose123'),
('Lucas', 'Costa', 'lucas@email.com', 'lucas123'),
('Poliana', 'Bonetti', 'poliana@email.com', 'poli123'),
('Vinícius', 'Mourão', 'vinicius@email.com', 'vini123'),
('Angelina', 'Argentieri', 'angelina@email.com', 'angelina123');

INSERT INTO livros (titulo, descricao, autor) VALUES
('Livro A', 'Descricao do Livro A', 'Autor A'),
('Livro B', 'Descricao do Livro B', 'Autor B'),
('Livro C', 'Descricao do Livro C', 'Autor C'),
('Livro D', 'Descricao do Livro D', 'Autor D'),
('Livro E', 'Descricao do Livro E', 'Autor E'),
('Livro F', 'Descricao do Livro F', 'Autor F'),
('Livro G', 'Descricao do Livro G', 'Autor G'),
('Livro H', 'Descricao do Livro H', 'Autor H'),
('Livro I', 'Descricao do Livro I', 'Autor I'),
('Livro J', 'Descricao do Livro J', 'Autor J'),
('Livro K', 'Descricao do Livro K', 'Autor K'),
('Livro L', 'Descricao do Livro L', 'Autor L'),
('Livro M', 'Descricao do Livro M', 'Autor M'),
('Livro N', 'Descricao do Livro N', 'Autor N'),
('Livro O', 'Descricao do Livro O', 'Autor O');

INSERT INTO estoque (id_livros, quantidade_atual) VALUES
(1, 10), (2, 2), (3, 21), (4, 1), (5, 3),
(6, 4), (7, 6), (8, 9), (9, 7), (10, 10);

INSERT INTO log_movimentacao_estoque (data_movimentacao, tipo, quantidade, id_usuario, id_livros) VALUES
('2026-01-01', 'Entrada', 10, 1, 1),
('2026-01-02', 'Saida', 2, 2, 2),
('2026-01-03', 'Entrada', 5, 3, 3),
('2026-01-04', 'Saida', 1, 4, 4),
('2026-01-05', 'Entrada', 20, 5, 5),
('2026-01-06', 'Saida', 3, 6, 6),
('2026-01-07', 'Entrada', 15, 7, 7),
('2026-01-08', 'Saida', 5, 8, 8),
('2026-01-09', 'Entrada', 12, 9, 9),
('2026-01-10', 'Saida', 4, 10, 10);



-- Atividade 3

-- 1-)
select nome, sobrenome, email from usuarios order by nome asc;

-- 2-)
select 
    livros.titulo, 
    estoque.quantidade_atual 
from livros 
inner join estoque on livros.id_livros = estoque.id_livros;

-- 3-)
select 
    usuarios.nome, 
    livros.titulo, 
    log_movimentacao_estoque.quantidade, 
    log_movimentacao_estoque.tipo 
from log_movimentacao_estoque
inner join usuarios on log_movimentacao_estoque.id_usuario = usuarios.id_usuario
inner join livros on log_movimentacao_estoque.id_livros = livros.id_livros;

-- 4-)
select livros.titulo, estoque.quantidade_atual
from livros
inner join estoque 
    on livros.id_livros = estoque.id_livros
where estoque.quantidade_atual < 5;

-- Atividade 4

-- 1-)
update usuarios
    set sobrenome = 'Lemes Caliman'
    where id_usuario = 1;
    
-- 2-)
update estoque
    set quantidade_atual = quantidade_atual +10
    where id_livros = 5;
    
    
-- 3-)
update usuarios
    set senha = 123456
    where email = 'ana@email.com';
    
    
-- 4-)
update estoque
    set quantidade_atual = 1
    where quantidade_atual = 0;

-- Atividade 5

-- 1-)
delete
 FROM livros
WHERE id_livros = 10;

-- 2-)
delete from livros
where id_livros = 2;

-- 3-)
-- erro por causa do restrict
delete from usuarios
where id_usuario = 1;

-- 4-)
update log_movimentacao_estoque
set tipo = 'Ajuste Temporário'
where id_movimentacao = 1;

delete from log_movimentacao_estoque
where tipo = 'Ajuste Temporário';
