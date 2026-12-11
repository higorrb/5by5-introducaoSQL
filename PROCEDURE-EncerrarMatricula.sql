CREATE or alter PROCEDURE Encerrar_matricula
    @pAno      INT,
    @pSemestre INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE 
    @codigoMatricula char(5),
    --manter o status da fetch sem alterar quando entrar na outra proccedure
    @statusFetch int;

    -- Declaração do cursor
    DECLARE curMatriculas CURSOR LOCAL FAST_FORWARD FOR
        SELECT m.codigo
        FROM dbo.matricula m
        WHERE m.ano      = @pAno
          AND m.semestre = @pSemestre;

    OPEN curMatriculas;

    FETCH NEXT FROM curMatriculas
    INTO @codigoMatricula;

    SET @statusFetch = @@FETCH_STATUS;

    WHILE @statusFetch = 0
    BEGIN
        -- Lógica executada para cada linha
        --CHAMAR PROCEDURE DA DISCIPLINA MATRICULA
        EXEC Encerrar_disciplina_matricula 
        @codigo_Matricula = @codigoMatricula;

        --difinindo encerrado para as matriculas
        UPDATE dbo.Matricula
        SET Status = 'Encerrado'
        WHERE Codigo = @codigoMatricula;

        -- Chamar outras procedures, fazer cálculos...
        FETCH NEXT FROM curMatriculas
        INTO @codigoMatricula;

        SET @statusFetch = @@FETCH_STATUS;
    END;

    CLOSE curMatriculas;
    DEALLOCATE curMatriculas;
END;
GO


--TESTANDO O PROCEDURE
EXEC Encerrar_matricula
    @pAno = 2026,
    @pSemestre = 2;
go



SELECT
    dm.codigo_matricula,
    a.Nome AS Aluno,
    m.Ano,
    m.Semestre,
    dm.sigla_disciplina,
    d.Nome AS Disciplina,
    dm.Nota1,
    dm.Nota2,
    dm.Notasub,
    dm.media_final,
    d.Carga_horaria,
    d.Carga_horaria - dm.faltas as Presenca,
    dm.faltas,
    dm.Situacao,
    m.Status AS Status_Matricula
FROM Disciplina_matricula dm
INNER JOIN Matricula m
    ON dm.codigo_matricula = m.Codigo
INNER JOIN Aluno a
    ON m.RA = a.RA
INNER JOIN Disciplina d
    ON dm.sigla_disciplina = d.Sigla
ORDER BY
    m.Codigo,
    dm.sigla_disciplina;