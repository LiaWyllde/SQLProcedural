USE algoritmos;

----------

DECLARE @numero INT,
    @total INT
SET @total = 1
SET @numero = 10

WHILE(@numero > 1)
    BEGIN
        SET @total = @total * @numero
        SET @numero = @numero - 1
    END
PRINT @total

----------

DECLARE @a INT,
    @b INT,
    @c INT,
    @delta INT,
    @x1 DECIMAL(4, 2),
    @x2 DECIMAL(4, 2)

SET @a = 1
SET @b = -5
SET @c = 4
SET @delta = (@b * @b) - 4 * @a * @c

PRINT (@delta)
IF (@delta >= 0)
    BEGIN
        PRINT ('Raizes existem')
        SET @x1 = (-@b + SQRT(@delta)) / (2 * @a)
        IF (@delta != 0)
            BEGIN
                SET @x2 = (-@b - SQRT(@delta)) / (2 * @a)
                PRINT ('x1 = ' + CAST(@x1 AS VARCHAR(5)) + '; x2 = ' + CAST(@x2 AS VARCHAR(5)))
            END
        ELSE
            BEGIN
                PRINT ('x1 e x2 = ' + CAST(@x1 AS VARCHAR(5)))
            END
    END
ELSE
    BEGIN
        PRINT ('Raizes nao existem')
    END

----------

DECLARE @ana DECIMAL(4, 2),
    @maria DECIMAL(4, 2),
    @quantAnos INT

SET @ana = 1.10
SET @maria = 1.50
SET @quantAnos = 0

WHILE(@ana < @maria)
    BEGIN
        SET @ana = @ana + 0.03
        SET @maria = @maria + 0.02
        SET @quantAnos = @quantAnos + 1
    END
PRINT ('Anos para Ana ser maior que Maria: ' + CAST(@quantAnos AS VARCHAR(3)) + ' Anos')

----------

DECLARE @N INT = 10,
    @cta INT = 0,
    @base INT = 1,
    @termo INT;

WHILE @cta < @numero
    BEGIN
        IF @cta < @numero
            BEGIN
                SET @termo = @base;
                PRINT @termo;
                SET @cta = @cta + 1;
            END

        IF @cta < @numero
            BEGIN
                SET @termo = @base + 3;
                PRINT @termo;
                SET @cta = @cta + 1;
            END

        IF @cta < @numero
            BEGIN
                SET @termo = @base + 3;
                PRINT @termo;
                SET @cta = @cta + 1;
            END

        SET @base = @base + 1;
    END

----------

CREATE TABLE Produto
(
    codigo     INT           NOT NULL,
    nome       VARCHAR(30)   NOT NULL,
    valor      DECIMAL(7, 2) NOT NULL,
    vencimento DATE          NOT NULL
        PRIMARY KEY (codigo)
)

DECLARE @codigoProduto INT,
    @nomeProduto VARCHAR(30),
    @valorProduto DECIMAL(7, 2),
    @produto DATE

SET @codigoProduto = 50001

WHILE(@codigoProduto <= 50001)
    BEGIN
        SET @nomeProduto = 'Produto ' + CAST(@codigoProduto - 50000 AS VARCHAR(3))
        SET @valorProduto = (RAND() * 100.00) + 10.00
        SET @produto = DATEDIFF(DAY, GETDATE(), CAST(RAND() * 7 AS INT) + 3)
        INSERT INTO Produto VALUES (@codigoProduto, @nomeProduto, @valorProduto, @produto)
        SET @codigoProduto = @codigoProduto + 1
    END

----------

CREATE TABLE Livro
(
    ID          INT NOT NULL,
    titulo      VARCHAR(30),
    qtd_paginas INT,
    qtd_estoque INT
        PRIMARY KEY (ID)
)

DECLARE @codigoLivro INT,
    @tituloLivro VARCHAR(30),
    @qtdPaginas DECIMAL(7, 2),
    @qtdEstoque DATE

SET @codigoLivro = 981101

WHILE(@codigoProduto <= 981150)
    BEGIN
        SET @tituloLivro = 'Livro ' + CAST(@codigoLivro AS VARCHAR(3))
        SET @qtdPaginas = (CAST(RAND() * 400 AS INT)) + 100
        SET @qtdEstoque = (CAST(RAND() * 20 AS INT)) + 2
        INSERT INTO Livro VALUES (@codigoLivro, @tituloLivro, @qtdPaginas, @qtdEstoque)
        SET @codigoLivro = @codigoLivro + 1
    END

