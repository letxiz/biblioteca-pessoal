
-- Criação da base de dados
CREATE DATABASE biblioteca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- *****************************************************

-- Criação de um usuário para manutenção do banco nesse projeto
CREATE USER 'biblioteca'@'localhost' IDENTIFIED BY '123456';

-- Atribuindo privilégios para o usuário criado 
GRANT ALL PRIVILEGES ON biblioteca.* TO 'biblioteca'@'localhost';
FLUSH PRIVILEGES;

-- *****************************************************


USE biblioteca;

-- Tabela de gêneros
CREATE TABLE IF NOT EXISTS  genero (
	id bigint not null auto_increment,
    nome varchar(100) not null,
	PRIMARY KEY (id)
); 


-- Tabela de obras, com id auto incrementado e pegando genero por genero_id 
CREATE TABLE IF NOT EXISTS  obra (
	id bigint NOT NULL AUTO_INCREMENT,
	titulo varchar(100) CHARACTER SET utf8mb4 DEFAULT NULL,
    genero_id bigint not null,
    autor varchar(100) CHARACTER SET utf8mb4 DEFAULT NULL,
    status_leitura boolean default 1, -- 1 assistido / 0 não assistido
    nota bigint,
    descricao varchar(500),
	
    PRIMARY KEY (id),
    CONSTRAINT `fk_id_genero` FOREIGN KEY (`genero_id`) REFERENCES `genero` (`id`) 
     ON UPDATE CASCADE ON DELETE CASCADE,
     
     CHECK (nota BETWEEN 1 AND 5)
);

-- *****************************************************

-- Indice de busca por ID da obra 
CREATE INDEX ix_obra_id 
  ON obra (id);

-- Indice de busca por status da obra 
CREATE INDEX ix_obra_status 
  ON obra (status_leitura);


-- *****************************************************

-- Dados Iniciais para Gênero
INSERT INTO genero (id, nome) VALUE (null, "Ação");
INSERT INTO genero (id, nome) VALUE (null, "Comédia");
INSERT INTO genero (id, nome) VALUE (null, "Suspense");
INSERT INTO genero (id, nome) VALUE (null, "Terror");
INSERT INTO genero (id, nome) VALUE (null, "Romance");
INSERT INTO genero (id, nome) VALUE (null, "Finanças");


-- Dados iniciais para obra
INSERT INTO obra (id, titulo, genero_id, autor,  status_leitura, nota, descricao) value
(NULL, "A culpa é das estrelas", 5, "John Green", 1, 2, "narra o romance emocionante entre Hazel Grace, 16 anos, com câncer terminal de pulmão, e Augustus Waters, 17, ex-jogador de basquete que perdeu uma perna para a doença"),
(NULL, "Pai Rico, Pai Pobre", 6, "John Green", 0, null, "O recado é ousado e direto: boa formação e notas altas não bastam para assegurar o sucesso de alguém.");








  
  
  
