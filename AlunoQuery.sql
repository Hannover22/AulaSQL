CREATE DATABASE GabrielPedro_Matricula;
USE GabrielPedro_Matricula;

CREATE TABLE Aluno_(
	RA INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Nome VARCHAR(50) NOT NULL,
	CPF NVARCHAR(14) NOT NULL,
	CONSTRAINT uq_cpf UNIQUE (cpf)
);

CREATE TABLE Matricula_(
	Codigo INT	IDENTITY(1,1) NOT NULL,
	Aluno INT NOT NULL,
	Ano INT NOT NULL,
	Semestre INT NOT NULL,
	Condicao CHAR(1) NOT NULL DEFAULT 'I',
	CONSTRAINT pk_matricula PRIMARY KEY (Codigo, Semestre, Ano), 
	CONSTRAINT fk_aluno FOREIGN KEY (Aluno) REFERENCES Aluno_(RA)
);

CREATE TABLE Disciplina_(
	SIGLA NVARCHAR(6) NOT NULL PRIMARY KEY,
	Nome VARCHAR(50) NOT NULL,
	Ementa VARCHAR(255) NOT NULL,
	Carga_Horaria INT NOT NULL DEFAULT 0,
);

CREATE TABLE DisciplinaMatricula_(
	ID INT IDENTITY(1,1) NOT NULL,
	SUB numeric(3,1) NOT NULL,
	Nota1 numeric(3,1) NOT NULL,
	Nota2 numeric(3,1) NOT NULL,
	Faltas INT NOT NULL DEFAULT 0,
	Situacao CHAR(20) NOT NULL DEFAULT 'Em andamento',
	MediaFinal numeric(3, 1),
	Sigla_Disciplina NVARCHAR(6) NOT NULL,
	Matricula INT,
	Semestre INT, 
	Ano INT,
	CONSTRAINT pk_id PRIMARY KEY (Sigla_Disciplina, Matricula, Semestre, Ano),
	CONSTRAINT fk_matricula FOREIGN KEY (Matricula, Semestre, Ano) REFERENCES Matricula_(Codigo, Semestre, Ano),
	CONSTRAINT fk_disciplina FOREIGN KEY (Sigla_Disciplina) REFERENCES Disciplina_(SIGLA)
);

CREATE TABLE Fone_(
	ID INT NOT NULL,
	Tipo VARCHAR(15) NOT NULL,
	Fone NVARCHAR(11) NOT NULL,
	CONSTRAINT pk_fone PRIMARY KEY (id, fone), CONSTRAINT fk_fone_pessoa FOREIGN KEY (id) REFERENCES Aluno_(RA)
);



INSERT INTO Aluno_ 
VALUES('Rogerinho', '28409242894'),
	('Marquinho', '28430022803'),
	('Robertinho', '41338821821');

select * from Aluno_;

DELETE FROM Matricula_ WHERE Matricula_.Ano = 3;
select * from Matricula_;
SELECT * FROM Disciplina_;

INSERT INTO Disciplina_ 
VALUES ('ING-02', 'Ingles II', 'Verbos e pronomes da lingua inglesa', 40),
	('EST-01', 'Estatistica', 'Calculos matematicos e interpretaçao de tabelas', 80),
	('EGS-02', 'Engenharia de Software', 'Estruturação e arquitetura de softwares', 80),
	('TSI-03', 'Sistemas de Informação', 'Manipulação de informações', 80),
	('LGP-01', 'Gestão de projetos', 'Introdução a ', 40)
INSERT INTO Matricula_ 
VALUES(1, 1, 2, 'A'),
	(2, 3, 1, 'A'),
	(3, 4, 1, 'A');

INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES ('TSI-03', 1, 2, 1, 3, 0, 8, 6);
INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES('LGP-01', 1, 2, 1, 5, 0, 9, 6);
INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES('EST-01', 1, 2, 1, 7, 0, 8, 8);
INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES('EGS-02', 2, 1, 3, 2, 6, 8, 2);
INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES('EGS-02', 3, 1, 4, 6, 0, 7, 6);
INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES('TSI-03', 2, 1, 3, 1, 0, 10, 8);
INSERT INTO DisciplinaMatricula_ (Sigla_Disciplina, Matricula, Semestre, Ano, Faltas, SUB, Nota1, Nota2) 
VALUES('ING-02', 2, 1, 3, 1, 0, 10, 8);

SELECT * FROM DisciplinaMatricula_;
select * from Disciplina_;
DELETE FROM Aluno_;


SELECT a.RA, a.Nome, m.Ano, m.Semestre FROM Aluno_ a JOIN Matricula_ m ON a.RA = m.Codigo; 
SELECT 
	a.RA, 
	a.Nome AS Aluno_,
	a.CPF,
	m.Ano AS Ano_Da_Matricula,
	m.Semestre,
	dm.Nota1 AS Nota_1,
	dm.Nota2 AS Nota_2,
	dm.SUB,
	dm.Faltas,
	dm.MediaFinal,
	dm.Situacao,
	d.SIGLA,
	d.Nome AS Disciplina,
	d.Ementa, d.Carga_Horaria

	FROM Aluno_ a INNER JOIN Matricula_ m ON a.RA = m.Codigo
	INNER JOIN DisciplinaMatricula_ dm 
	ON m.Codigo = dm.Matricula 
	INNER JOIN Disciplina_ d
	ON dm.Sigla_Disciplina = d.SIGLA;
GO


CREATE TRIGGER Nome_Trigger
ON dbo.Aluno_
AFTER INSERT
AS
BEGIN
	PRINT ('Hello world! It works!')
END
GO

CREATE OR ALTER PROCEDURE SP_CadastrarAluno
	@pRA INT,
	@pNOME VARCHAR(50),
	@pCPF VARCHAR(11),
	@pTELEFONE NVARCHAR(11),
	@pTIPOTELEFONE VARCHAR(15)
AS
BEGIN
	INSERT INTO Aluno_ VALUES( @pRA, @pNOME, @pCPF)
	IF @pTELEFONE IS NOT NULL AND @pTIPOTELEFONE
	BEGIN
		INSERT INTO Fone_ VALUES( @pRA, @pTELEFONE, @pTIPOTELEFONE)
	END
END
GO

CREATE OR ALTER PROCEDURE CRIA_MATRICULA(
	@Aluno INT NOT NULL,
	@Ano INT NOT NULL,
	@Semestre INT NOT NULL
)
AS
BEGIN
	INSERT INTO Matricula_ VALUES (@Aluno, @Ano, @Semestre, 'A')
END

CREATE OR ALTER PROCEDURE CRIA_DISCIPLINA(
	@Sigla VARCHAR(6),
	@Ementa VARCHAR(255),
	@Carga_Horaria INT
)
AS
BEGIN 
	INSERT INTO Disciplina_ VALUE (@Sigla, @Ementa, @Carga_Horaria)
END

Nome VARCHAR(50) NOT NULL,
	Ementa VARCHAR(255) NOT NULL,
	Carga_Horaria INT NOT NULL DEFAULT 0,
CREATE TRIGGER CalculaMedia
ON dbo.DisciplinaMatricula_
AFTER INSERT
AS
BEGIN
  DECLARE
    @nota1 numeric(3, 1),
    @nota2 numeric(3, 1),
    @sub numeric(3, 1),
    @media numeric (3, 1)

  SELECT @nota1 = i.nota1, @nota2 = i.nota2, @sub = i.sub FROM INSERTED i

  IF (@nota1 + @nota2)/2 < 6
  BEGIN

    IF @nota1 > @nota2
    BEGIN
      SET @media = (@nota1 + @sub)/2
    END

    IF @nota2 > @nota1
      BEGIN
        SET @media = (@nota2 + @sub)/2
      END

    IF @nota2 = @nota1
      BEGIN
        SET @media = (@nota2 + @nota1)/2
      END

  END
  ELSE
  BEGIN
    SET @media = (@nota2 + @nota1)/2
  END

  UPDATE d
  SET MediaFinal = @media
  FROM DisciplinaMatricula_ d
  JOIN INSERTED i ON d.id = i.id
  JOIN Matricula_ m ON d.Matricula = m.Codigo
  WHERE d.id = i.id;

END
GO

CREATE TRIGGER trg_AtualizaSituacao
ON dbo.DisciplinaMatricula_
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
	DECLARE
		@Faltas INT,
		@Carga_horaria INT,
		@Presenca INT,
		@Situacao VARCHAR(20)
		
		SELECT @Faltas = i.Faltas * 4 FROM INSERTED i;
		SELECT @Carga_horaria = d.Carga_Horaria FROM Disciplina_ d JOIN INSERTED i ON d.SIGLA = i.Sigla_Disciplina
		WHERE i.Sigla_Disciplina = d.SIGLA;
		SELECT @Presenca = @Carga_horaria - @Faltas;

    UPDATE d
    SET d.situacao = CASE
		WHEN i.MediaFinal < 6 OR @Presenca < @Carga_horaria * 0.70 THEN 'Reprovado'
		ELSE 'Aprovado'
	END
    FROM dbo.DisciplinaMatricula_ d
    INNER JOIN INSERTED i ON d.id = i.id;
END
GO

CREATE OR ALTER PROCEDURE Encerrar_Semestre(
	@Situacao VARCHAR(20),
	@Ano INT,
	@Semestre INT
) AS 
BEGIN
	SET NOCOUNT ON;

	DECLARE @matricula INT;
	DECLARE @ra INT

	DECLARE curMatriculas CURSOR LOCAL FAST_FORWARD FOR
		SELECT m.codigo, m.Aluno
		FROM Matricula_ m 
		WHERE m.ano = @Ano
		AND m.Semestre = @Semestre;

	OPEN curMatriculas;

	FETCH NEXT FROM curMatriculas
	INTO @matricula, @ra;

	WHILE @@FETCH_STATUS = 0
	BEGIN
		PRINT 'Processando matricula: ' + CAST(@matricula AS VARCHAR)
		+ ' | ra ' + cast (@ra AS VARCHAR);
		FETCH NEXT FROM curMatriculas
		INTO @codigoMatricula, @ra;
	END;
CLOSE curMatriculas;
DEALLOCATE curMatriculas;	
END
GO