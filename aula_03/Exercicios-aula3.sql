-- =========================================
-- EXERCÍCIO 01 - GAME ONLINE 
-- =========================================

CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id_classe INT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(50) NOT NULL,
    especialidade VARCHAR(100)
);

CREATE TABLE tb_personagens (
    id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT,
    poder_defesa INT,
    velocidade INT,
    id_classe INT,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id_classe)
);

INSERT INTO tb_classes (nome_classe, especialidade) VALUES
("Guerreiro", "Combate corpo a corpo"),
("Arqueiro", "Ataque a distancia"),
("Mago", "Magias ofensivas"),
("Assassino", "Dano critico"),
("Paladino", "Alta defesa");

INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, velocidade, id_classe) VALUES
("Stan Marsh", 2500, 1500, 800, 1),
("Ike Broflowski", 1800, 1200, 1500, 2),
("Toalinha", 2100, 900, 1700, 4),
("Kenny Mcormic", 3000, 2000, 700, 3),
("Sr Hankey", 1500, 1100, 900, 2),
("Jesus", 9999, 9999, 9999, 3),
("Eric Cartman", 900, 800, 1200, 3),
("Wendy Testaburguer", 2600, 1700, 850, 1);

SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens
WHERE nome LIKE "%C%";

SELECT p.nome, p.poder_ataque, c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe;

SELECT p.nome, c.nome_classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.id_classe = c.id_classe
WHERE c.nome_classe = "Arqueiro";

-- =========================================
-- EXERCÍCIO 02 - PIZZARIA
-- =========================================

CREATE DATABASE db_pizzaria_gen;
USE db_pizzaria_gen;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(100),
    tamanho_padrao VARCHAR(20)
);

CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    ingredientes VARCHAR(150),
    valor DECIMAL(6,2),
    borda_recheada BOOLEAN,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id_categoria)
);

INSERT INTO tb_categorias (nome_categoria, descricao, tamanho_padrao) VALUES
("Salgada", "Pizzas tradicionais salgadas", "Grande"),
("Doce", "Pizzas doces", "Media"),
("Vegetariana", "Sem carne", "Grande"),
("Premium", "Ingredientes nobres", "Grande"),
("Fit", "Baixa caloria", "Media");

INSERT INTO tb_pizzas (nome, ingredientes, valor, borda_recheada, id_categoria) VALUES
("Mussarela", "Queijo e molho", 40.00, true, 1),
("Calabresa", "Calabresa e cebola", 48.00, true, 1),
("Marguerita", "Queijo, tomate e manjericao", 55.00, false, 3),
("Chocolate", "Chocolate e morango", 52.00, true, 2),
("Romeu e Julieta", "Goiabada e queijo", 50.00, false, 2),
("Frango Fit", "Frango e cottage", 60.00, false, 5),
("Camarão Premium", "Camarao e catupiry", 95.00, true, 4),
("Moda da Casa", "Ingredientes especiais", 70.00, true, 4);

SELECT * FROM tb_pizzas
WHERE valor > 45.00;

SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas
WHERE nome LIKE "%M%";

SELECT p.nome, p.valor, c.nome_categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria;

SELECT p.nome, p.valor
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = "Doce";

-- =========================================
-- EXERCÍCIO 04 - AÇOUGUE
-- =========================================

CREATE DATABASE db_marcia_carnes;
USE db_marcia_carnes;

CREATE TABLE tb_categoria(
id bigint AUTO_INCREMENT PRIMARY KEY,
temperatura VARCHAR(50),
descricao VARCHAR(50)
);

INSERT INTO tb_categoria (descricao, temperatura)
VALUE ("Bovino","refrigerado"),
      ("Suino","refrigerado"),
      ("Aves","refrigerado"),
      ("Temperos","nao refrigerado"),
      ("Outros","nao refrigerado");

CREATE TABLE tb_produtos(
id bigint AUTO_INCREMENT PRIMARY KEY,
nome_produto VARCHAR(50),
validade date,
peso VARCHAR(5),
categoria_id bigint NOT NULL,
valor decimal(4,2),
FOREIGN KEY (categoria_id) REFERENCES tb_categoria(id)
);


INSERT INTO tb_produtos (nome_produto, validade,peso, valor, categoria_id)
VALUE ("Contra-filé","2026-04-06","1.5kg",39.70,1),
	  ("Alcatra","2026-04-18","1.0kg",59.90,1),
      ("Picanha","2026-05-10","1.2kg",89.90,1),
      ("Costela Suina","2026-04-20","1.5kg",39.90,2),
      ("Lombo Suino","2026-04-22","1.0kg",34.90,2),
      ("Asa de Frango","2026-04-18","1.2kg",18.90,3),
      ("Sal Grosso","2027-01-01","1kg",6.90,4),
      ("Carvao 5kg","2027-12-31","5kg",29.90,5),
      ("Acendedor de Carvao","2028-06-01","500ml",14.90,5);
      
		SELECT * FROM tb_produtos WHERE valor < 50.00;
		SELECT * FROM tb_produtos WHERE valor > 50.00 AND valor < 150 ;
        SELECT * FROM tb_produtos WHERE nome LIKE "%C%";
        
        SELECT p.nome_produto,p.peso,p.valor,c.descricao AS categoria,c.temperatura
		FROM tb_produtos p
		INNER JOIN tb_categoria c
		ON p.categoria_id = c.id;
        
        
        SELECT p.nome_produto,p.valor,c.descricao AS categoria
		FROM tb_produtos p
		INNER JOIN tb_categoria c
		ON p.categoria_id = c.id
		WHERE c.descricao = "Aves";