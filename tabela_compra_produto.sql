-- Criação das tabelas conforme o modelo lógico

CREATE TABLE Cliente (
    Id_Cliente Integer PRIMARY KEY,
    Endereco Varchar(80),
    Nome Varchar(80),
    CEP Char(8),
    CPF Char(11),
    Telefone Varchar(50),
    DT_Nasc Date,
    Sexo Char(1),
    Email Varchar(80)
);

CREATE TABLE Atendente (
    ID_Atendente integer PRIMARY KEY,
    CEP Char(8),
    Endereco Varchar(80),
    Nome Varchar(80),
    Matricula Char(11),
    Email Varchar(80),
    Telefone Varchar(50),
    CPF Char(11),
    RG Char(8),
    Pis Char(11)
);

CREATE TABLE Produto (
    ID_Produto integer PRIMARY KEY,
    Valor_unitario Numeric(5,2),
    Descricao Varchar(300),
    Marca Varchar(20)
);

CREATE TABLE Compras (
    ID_Compras integer PRIMARY KEY,
    Id_Cliente Integer,
    ID_Atendente integer,
    Hora_Pagamento timestamp,
    DT_Compra Date,
    Forma_Pagamento varchar(10),
    VL_Total Numeric(5,2),
    FOREIGN KEY(Id_Cliente) REFERENCES Cliente(Id_Cliente),
    FOREIGN KEY(ID_Atendente) REFERENCES Atendente(ID_Atendente)
);

CREATE TABLE Compra_Produto (
    ID_Compras integer,
    ID_Produto integer,
    Quantde_Produto Numeric(5),
    VL_Parcial Numeric(5,2),
    PRIMARY KEY(ID_Compras, ID_Produto),
    FOREIGN KEY(ID_Compras) REFERENCES Compras(ID_Compras),
    FOREIGN KEY(ID_Produto) REFERENCES Produto(ID_Produto)
);
