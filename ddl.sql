-- Criando Um banco de Dados;
CREATE DATABASE gravadora;

-- ATIVAR O BANCO DE DADOS;
USE gravadora;

-- criando tabela cd (entidade forte)

CREATE TABLE CD(

	idCD int primary key,
	nome varchar(50) not null,
	gravadora varchar(100) not null
);


-- CRIANDO A TABELA CANTOR (entidade forte)

CREATE TABLE cantor (
	idCantor INT PRIMARY KEY,
	nomeCantor varchar(100) not null,
	biografia VARCHAR(500) not null
);

-- CRIANDO A TABELA MUSICA (depende de CD e do Cantor)

CREATE TABLE musica (
	idMusica INT primary KEY,
    idCantor INT, 
    idCD int,
	nomeMusica varchar(50) not null,
    tempo int not null, 
    genero varchar(50) not null,
    
    -- CONSTRAINT (RESTRIÇÕES)check
    foreign key (idCantor) references cantor(idCantor),
    foreign key (idCD) references CD(idCD)
);



