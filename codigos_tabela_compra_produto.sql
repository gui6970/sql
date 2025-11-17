-- Inserir registros nas tabelas

-- Clientes
INSERT INTO Cliente (Id_Cliente, Endereco, Nome, CEP, CPF, Telefone, DT_Nasc, Sexo, Email)
VALUES 
(1, 'Rua A, 123', 'Maria Silva', '12345678', '12345678901', '(11) 98765-4321', '1985-05-15', 'F', 'maria.silva@email.com'),
(2, 'Rua B, 456', 'João Pereira', '23456789', '23456789012', '(11) 91234-5678', '1990-08-20', 'M', 'joao.pereira@email.com'),
(3, 'Rua C, 789', 'Ana Souza', '34567890', '34567890123', '(11) 92345-6789', '1988-03-10', 'F', 'ana.souza@email.com');

-- Atendentes
INSERT INTO Atendente (ID_Atendente, CEP, Endereco, Nome, Matricula, Email, Telefone, CPF, RG, Pis)
VALUES 
(1, '12345678', 'Av. Paulista, 500', 'Carlos Costa', '12345678901', 'carlos.costa@email.com', '(11) 98765-4321', '98765432100', '12345678', '12345678901'),
(2, '23456789', 'Rua das Flores, 200', 'Roberta Lima', '23456789012', 'roberta.lima@email.com', '(11) 93456-7890', '23456789012', '23456789', '23456789012'),
(3, '34567890', 'Rua dos Três, 300', 'Fernanda Martins', '34567890123', 'fernanda.martins@email.com', '(11) 91234-5678', '34567890123', '34567890', '34567890123');

-- Produtos
INSERT INTO Produto (ID_Produto, Valor_unitario, Descricao, Marca)
VALUES 
(1, 100.00, 'Smartphone', 'Samsung'),
(2, 50.00, 'Fones de Ouvido', 'Sony'),
(3, 200.00, 'Notebook', 'Dell');

-- Compras
INSERT INTO Compras (ID_Compras, Id_Cliente, ID_Atendente, Hora_Pagamento, DT_Compra, Forma_Pagamento, VL_Total)
VALUES 
(1, 1, 1, '2025-10-01 14:30:00', '2025-10-01', 'Cartão', 350.00),
(2, 2, 2, '2025-10-02 15:00:00', '2025-10-02', 'Dinheiro', 250.00),
(3, 3, 3, '2025-10-03 16:30:00', '2025-10-03', 'Pix', 450.00);

-- Compra_Produto
INSERT INTO Compra_Produto (ID_Compras, ID_Produto, Quantde_Produto, VL_Parcial)
VALUES 
(1, 1, 1, 100.00),
(1, 2, 2, 50.00),
(2, 2, 1, 50.00),
(2, 3, 1, 200.00),
(3, 1, 1, 100.00),
(3, 3, 1, 200.00);

Consultas SQL
SELECT 
    c.Nome AS Cliente, 
    a.Nome AS Atendente, 
    comp.VL_Total AS Valor_Total
FROM Compras comp
JOIN Cliente c ON comp.Id_Cliente = c.Id_Cliente
JOIN Atendente a ON comp.ID_Atendente = a.ID_Atendente;

SELECT 
    p.Descricao AS Produto, 
    cp.Quantde_Produto AS Quantidade, 
    cp.VL_Parcial AS Valor_Parcial,
    comp.ID_Compras AS Compra
FROM Compra_Produto cp
JOIN Produto p ON cp.ID_Produto = p.ID_Produto
JOIN Compras comp ON cp.ID_Compras = comp.ID_Compras;

SELECT * 
FROM Compras
WHERE DT_Compra > '2025-10-01';

SELECT 
    c.Nome AS Cliente,
    COUNT(comp.ID_Compras) AS Numero_Compras
FROM Compras comp
JOIN Cliente c ON comp.Id_Cliente = c.Id_Cliente
GROUP BY c.Nome
HAVING COUNT(comp.ID_Compras) > 1;

Alterações e Atualizações

ALTER TABLE Produto
ADD COLUMN Estoque INTEGER;

UPDATE Produto
SET Estoque = 100;

UPDATE Cliente
SET Email = 'maria.silva@novoemail.com'
WHERE Nome = 'Maria Silva';

Consultas de Agregação e Junção

SELECT SUM(VL_Total) AS Total_Vendas
FROM Compras;

SELECT 
    p.Descricao AS Produto, 
    p.Valor_unitario AS Valor
FROM Produto p
WHERE p.Valor_unitario = (SELECT MAX(Valor_unitario) FROM Produto);

SELECT 
    a.Nome AS Atendente, 
    COUNT(comp.ID_Compras) AS Numero_Vendas
FROM Atendente a
LEFT JOIN Compras comp ON a.ID_Atendente = comp.ID_Atendente
GROUP BY a.Nome;
