CREATE or alter PROCEDURE Encerrar_disciplina_matricula
    @codigo_Matricula varchar(5)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE 
        @sigla_dis char(3),
        @nota1 numeric(3,1),
		@nota2 numeric(3,1),
		@notasub numeric(3,1),
		@media numeric(3,1),
        @faltas int,
        @situacao varchar(20),
        --presenca e carga_horaria eu nao pego da disciplina_matricula(apenas verifico na disciplinas e mando a situacao)
        @presenca int,
        @carga_horaria int
        

    -- Declaração do cursor
    DECLARE curDis_Matriculas CURSOR LOCAL FAST_FORWARD FOR
        SELECT dm.sigla_disciplina, dm.nota1, dm.nota2, dm.notasub, dm.media_final, dm.faltas, dm.Situacao
        FROM dbo.Disciplina_matricula dm
        WHERE dm.codigo_matricula = @codigo_Matricula;

    OPEN curDis_Matriculas;

    FETCH NEXT FROM curDis_Matriculas
    INTO 
        @sigla_dis,
        @nota1,
		@nota2,
		@notasub,
		@media,
        @faltas,
        @situacao;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- Lógica executada para cada linha
		if(@nota1 is not null or @nota2 is not null)
		begin
            if(@nota1 is null)
            begin 
                set @nota1 = 0 
            end

            if(@nota2 is null)
            begin 
                set @nota2 = 0 
            end

			if(@notasub is not null)
			begin
				if(@nota1 <= @nota2 and @notasub >= @nota1)
				begin
					set @media = (@notasub + @nota2)/2.0
				end

				else if(@nota2 <= @nota1 and @notasub >= @nota2)
				begin
					set @media = (@notasub + @nota1)/2.0
				end
			end

			else
			begin
				set @media = (@nota1 + @nota2)/2.0
			end

			if(@media < 5)
			begin
				set @situacao = 'Reprovado por Nota'
			end
	
			else if(@media < 7)
			begin
				set @situacao = 'Recuperacao'
			end
	    end 

        --VERIFICAR FALTAS
        select @carga_horaria = d.Carga_horaria
        from Disciplina d
        where d.Sigla = @sigla_dis

        set @presenca = @carga_horaria - @faltas

        if(@presenca < @carga_horaria * 0.75)
        begin
            set @situacao = 'Reprovado por Falta'
        end

        UPDATE dbo.Disciplina_matricula
        SET
            media_final = @media,
            Situacao = @situacao
        WHERE codigo_matricula = @codigo_Matricula
          AND sigla_disciplina = @sigla_dis;

        -- Chamar outras procedures, fazer cálculos...
        FETCH NEXT FROM curDis_Matriculas
        INTO 
        @sigla_dis,
        @nota1,
		@nota2,
		@notasub,
		@media,
        @faltas,
        @situacao;
    END;

    CLOSE curDis_Matriculas;
    DEALLOCATE curDis_Matriculas;
END;
GO