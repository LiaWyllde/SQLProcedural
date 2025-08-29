USE algoritmos;

 ----------

DECLARE @numero INT
DECLARE @eh     BIT;
SET @numero = 1;
SET @eh = 0;

IF (@numero % 2 = 0)
    BEGIN
        PRINT ('Multiplo de 2')
        SET @eh = 1;
    END
IF (@numero % 3 = 0)
    BEGIN
        PRINT ('Multiplo de 3')
        SET @eh = 1;
    END
IF (@numero % 5 = 0)
    BEGIN
        PRINT ('Multiplo de 5')
        SET @eh = 1;
    END

IF (@eh = 0)
    BEGIN
        PRINT ('Multiplo de nenhum deles')
    END

 ----------

DECLARE @numero1 INT;
DECLARE @numero2 INT;
DECLARE @numero3 INT;
DECLARE @maior INT;
DECLARE @menor INT;
SET @numero1 = 1;
SET @numero2 = 2;
SET @numero3 = 3;

IF (@numero1 > @numero2)
    BEGIN
        SET @maior = @numero1;
        SET @menor = @numero2;
    END
ELSE
    BEGIN
        SET @maior = @numero2;
        SET @menor = @numero1;
    END
IF (@numero3 > @maior)
    BEGIN
        PRINT ('Maior')
        PRINT (@numero3)
    END
ELSE
    BEGIN
        PRINT ('Maior')
        PRINT (@maior)
    END

IF (@numero3 < @menor)
    BEGIN
        PRINT ('Menor')
        PRINT (@numero3)
    END
ELSE
    BEGIN
        PRINT ('Menor')
        PRINT (@menor)
    END

----------

DECLARE @numero1 INT;
DECLARE @numero2 INT;
DECLARE @resultado INT;
DECLARE @soma INT;
DECLARE @cta INT;

SET @cta = 1;
SET @soma = 0;
SET @numero1 = 0;
SET @numero2 = 1;

WHILE (@cta < 16)
    BEGIN
        SET @resultado = @numero1 + @numero2;
        SET @numero2 = @numero1
        SET @numero1 = @resultado;
        SET @soma += @resultado;
        PRINT (@resultado)
        SET @cta += 1;

    END

PRINT ('Soma')
PRINT (@soma)

----------

DECLARE @frase  VARCHAR(100)
DECLARE @format VARCHAR(100)
DECLARE @cta    INT

SET @cta = 1
SET @frase = 'Otorrinolaringologista'
SET @format = ''
WHILE (@cta <= LEN(@frase))
    BEGIN
        IF (@cta % 2 = 0)
            BEGIN
                SET @format = @format + LOWER(SUBSTRING(@frase, @cta, 1))
            END
        ELSE
            BEGIN
                SET @format = @format + UPPER(SUBSTRING(@frase, @cta, 1))
            END
        SET @cta += 1
    END

PRINT (@format)

----------

DECLARE @frase VARCHAR(100)
DECLARE @format VARCHAR(100)
DECLARE @cta INT

SET @frase = 'otorrinolaringologista'
SET @cta = LEN(@frase)
SET @format = ''

WHILE (@cta >= 1)
    BEGIN
        SET @format = @format + SUBSTRING(@frase, @cta, 1)
        SET @cta -= 1
    END

PRINT(@format)

----------

CREATE TABLE Computador
(
    ID      INT           NOT NULL,
    Marca   VARCHAR(40)   NOT NULL,
    QtdRAM  INT           NOT NULL,
    TipoHD  VARCHAR(10)   NOT NULL,
    QtdHD   INT           NOT NULL,
    FreqCPU DECIMAL(7, 2) NOT NULL
        PRIMARY KEY (ID)
)

DECLARE @id INT = 10001;
DECLARE @ram INT;
DECLARE @tipoHD VARCHAR(10);
DECLARE @qtdHD INT;
DECLARE @freq DECIMAL(7, 2);

WHILE (@id < 10101)
    BEGIN
        SET @ram = CASE CAST(RAND() * 4 AS INT)
                       WHEN 0 THEN 2
                       WHEN 1 THEN 4
                       WHEN 2 THEN 8
                       ELSE 16
            END;

        SET @tipoHD = CASE @id % 3
                          WHEN 0 THEN 'HDD'
                          WHEN 1 THEN 'SSD'
                          ELSE 'M2 NVME'
            END;

        -- QTD HD
        IF @tipoHD = 'HDD'
            SET @qtdHD = CASE CAST(RAND() * 3 AS INT)
                             WHEN 0 THEN 500
                             WHEN 1 THEN 1000
                             ELSE 2000
                END;
        ELSE
            SET @qtdHD = CASE CAST(RAND() * 3 AS INT)
                             WHEN 0 THEN 128
                             WHEN 1 THEN 256
                             ELSE 512
                END;

        -- Frequencia CPU entre 1.70 e 3.20
        SET @freq = CAST(1.70 + (RAND() * (3.20 - 1.70)) AS DECIMAL(7, 2));

        INSERT INTO Computador (ID, Marca, QtdRAM, TipoHD, QtdHD, FreqCPU)
        VALUES (@id, CONCAT('Marca ', @id - 10000), @ram, @tipoHD, @qtdHD, @freq);

        SET @id = @id + 1;
    END;

SELECT *
FROM Computador
