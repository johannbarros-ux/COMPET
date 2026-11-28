DROP DATABASE IF exists banco;
CREATE DATABASE banco;
USE banco;

DROP TABLE IF EXISTS Gerente;
CREATE TABLE Gerente (
	idFuncionario INT PRIMARY KEY NOT NULL
);

DROP TABLE IF EXISTS Funcionario;
CREATE TABLE Funcionario (
	id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(20),
    idGerente INT,
    horario CHAR(11) NOT NULL,
    
	CONSTRAINT fk_funcionario_gerente FOREIGN KEY (idGerente) REFERENCES Gerente(idFuncionario)
);

ALTER TABLE Gerente ADD CONSTRAINT fk_gerente_funcionario FOREIGN KEY (idFuncionario) REFERENCES Funcionario(id);

DROP TABLE IF EXISTS TI;
CREATE TABLE TI (
	id INT PRIMARY KEY,

	CONSTRAINT fk_ti_funcionario FOREIGN KEY (id) REFERENCES Funcionario(id)
);

DROP TABLE IF EXISTS Cuidados;
CREATE TABLE Cuidados (
	id INT PRIMARY KEY,
    
    CONSTRAINT fk_cuidados_funcionario FOREIGN KEY (id) REFERENCES Funcionario(id)
);

DROP TABLE IF EXISTS Adotante;
CREATE TABLE Adotante (
	id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(20),
    cpf CHAR(11) NOT NULL UNIQUE
);

DROP TABLE IF EXISTS Adocao;
CREATE TABLE Adocao (
	id INT AUTO_INCREMENT PRIMARY KEY,
    idTI INT NOT NULL,
    idAdotante INT NOT NULL,
    data_date DATE,
    hora TIME,
    
    CONSTRAINT fk_adocao_ti FOREIGN KEY (idTI) REFERENCES TI(id),
    CONSTRAINT fk_adocao_adotante FOREIGN KEY (idAdotante) REFERENCES Adotante(id)
);

DROP TABLE IF EXISTS Cadastro;
CREATE TABLE Cadastro (
	id INT AUTO_INCREMENT PRIMARY KEY,
    idTI INT NOT NULL,
    data_date DATE,
    local_char VARCHAR(100),
    
    CONSTRAINT fk_cadastro_ti FOREIGN KEY (idTI) REFERENCES TI(id)
);

DROP TABLE IF EXISTS Animal;
CREATE TABLE Animal (
	id INT AUTO_INCREMENT PRIMARY KEY,
    idCadastro INT NOT NULL,
    idAdocao INT,
    porte VARCHAR(7),
    idade INT,
    raca VARCHAR(50),
    
    CONSTRAINT fk_animal_cadastro FOREIGN KEY (idCadastro) REFERENCES Cadastro(id),
    CONSTRAINT fk_animal_adocao FOREIGN KEY (idAdocao) REFERENCES Adocao(id)
);

DROP TABLE IF EXISTS Cuida;
CREATE TABLE Cuida (
	idCuidados INT,
    idAnimal INT,
    PRIMARY KEY (idCuidados, idAnimal),
    
    CONSTRAINT fk_cuida_cuidados FOREIGN KEY (idCuidados) REFERENCES Cuidados(id),
    CONSTRAINT fk_cuida_animal FOREIGN KEY (idAnimal) REFERENCES Animal(id)
);

INSERT INTO Funcionario (nome, telefone, horario) VALUES ("Ester Barbosa", "83999998888", "13:00-21:00"),
("Pedro Ferreita Dantas", "21912347890", "21:00-05:00");

INSERT INTO Gerente VALUES 
(1),
(2);

INSERT INTO Funcionario (nome, telefone, idGerente, horario) VALUES 
("Ruan Sampaio Lima", "83987879090", 1, "00:00-08:00"), 
("Matheus Henrique", "26996524748", 2, "02:00-10:00"),
("Bruna Armanda", "26983831246", 2, "01:00-09:00");

INSERT INTO TI VALUES 
(3),
(5);
INSERT INTO Cuidados VALUES (4);

INSERT INTO Cadastro (idTI, data_date, local_char) VALUES 
(3, NULL, NULL),
(3, "2026-02-20", "Abrigo Central - Campina Grande");

INSERT INTO Adotante (nome, telefone, cpf) VALUES
("Sergio Moreira Barros", NULL, "98435227537"),
("Matilda Vieira", "12953623748", "52728168032");

INSERT INTO Animal (idCadastro, idAdocao, porte, idade, raca) VALUES 
(1, NULL, "Medio", NULL, "Spitz Alemao"),
(2, NULL, "Pequeno", 5, "Munchkin");

INSERT INTO Cuida VALUES 
(4, 1);

INSERT INTO Adocao (idTI, idAdotante, data_date, hora) VALUES 
(5, 2, "2026-05-24", "08:30:47");

UPDATE Animal SET idAdocao = 1 WHERE id = 2;

-- Pergunta: Quais animais estão cadastrados na central de adoção e quais são suas características?
SELECT id, porte, idade, raca FROM Animal;

-- Pergunta: Quais animais são de porte médio ou são de pequeno porte e possuem pelo menos três anos?
SELECT id, porte, idade, raca FROM Animal
WHERE porte = 'Medio' OR (porte = 'Pequeno' AND idade >= 3);

-- Pergunta: Qual é o animal mais velho atualmente cadastrado?
SELECT id, raca, idade, porte FROM Animal ORDER BY idade DESC LIMIT 1;

-- Pergunta: Quais pessoas já realizaram um processo de adoção?
SELECT
    Adocao.id AS id_adocao,
    Adotante.nome AS nome_adotante,
    Adocao.data_date,
    Adocao.hora
FROM Adocao INNER JOIN Adotante ON Adocao.idAdotante = Adotante.id;

-- Pergunta: Quais animais foram adotados, quem os adotou e qual funcionário de TI foi responsável pelo processo?
SELECT
    Animal.id AS id_animal,
    Animal.raca,
    Adotante.nome AS nome_adotante,
    Funcionario.nome AS funcionario_responsavel,
    Adocao.data_date AS data_adocao
FROM Animal
INNER JOIN Adocao ON Animal.idAdocao = Adocao.id
INNER JOIN Adotante ON Adocao.idAdotante = Adotante.id
INNER JOIN TI ON Adocao.idTI = TI.id
INNER JOIN Funcionario ON TI.id = Funcionario.id;

-- Pergunta: Quais pessoas estão cadastradas como adotantes, incluindo aquelas que ainda não realizaram nenhuma adoção?
SELECT
    Adotante.id,
    Adotante.nome,
    Adocao.id AS id_adocao,
    Adocao.data_date
FROM Adotante
LEFT JOIN Adocao ON Adotante.id = Adocao.idAdotante;

-- Pergunta: Qual é a quantidade total de animais cadastrados?
SELECT COUNT(*) AS total_animais FROM Animal;

-- Pergunta: Quantos animais estão cadastrados em cada categoria de porte?
SELECT porte, COUNT(*) AS quantidade_animais
FROM Animal GROUP BY porte;

-- Pergunta: Quais adotantes já realizaram pelo menos um processo de adoção e quantas adoções cada um realizou?
SELECT
    Adotante.id,
    Adotante.nome,
    COUNT(Adocao.id) AS total_adocoes
FROM Adotante
LEFT JOIN Adocao ON Adotante.id = Adocao.idAdotante
GROUP BY Adotante.id, Adotante.nome HAVING COUNT(Adocao.id) >= 1;

-- Pergunta: Quais animais ainda estão disponíveis para adoção, onde foram cadastrados e qual funcionário foi responsável pelo cadastro?
SELECT
    Animal.id AS id_animal,
    Animal.raca,
    Animal.porte,
    Animal.idade,
    Cadastro.local_char AS local_cadastro,
    Funcionario.nome AS funcionario_responsavel
FROM Animal
INNER JOIN Cadastro ON Animal.idCadastro = Cadastro.id
INNER JOIN TI ON Cadastro.idTI = TI.id
INNER JOIN Funcionario ON TI.id = Funcionario.id
LEFT JOIN Adocao ON Animal.idAdocao = Adocao.id
WHERE Adocao.id IS NULL;

DROP VIEW IF exists vw_animais_disponiveis;
CREATE VIEW vw_animais_disponiveis AS
SELECT id, porte, idade, raca
FROM Animal WHERE idAdocao IS NULL;

DROP VIEW IF exists vw_adocoes_realizadas;
CREATE OR REPLACE VIEW vw_adocoes_realizadas AS
SELECT
    Adotante.nome,
    Adocao.data_date,
    Adocao.hora
FROM Adotante
INNER JOIN Adocao ON Adotante.id = Adocao.idAdotante;

