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
