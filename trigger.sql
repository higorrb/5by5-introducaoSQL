--CRIANDO TRIGGER
Create or alter trigger Teste_Trigger2 --nome da trigger que criou
on Aluno --Nome da tabela
after insert --depois de inserir na tabela
as
begin
	print('funciona!') --mostra no terminal
end
go

--trigger calcular media
create or alter trigger trg_inserir_disciplina_matricula
on disciplina_matricula
after insert, update
as
begin
	declare
		@nota1 numeric(3,1),
		@nota2 numeric(3,1),
		@notasub numeric(3,1),
		@media numeric(3,1) 
	

	select @nota1 = nota1, @nota2 = nota2, @notasub = NotaSub
	from inserted
	
	if(@nota1 is not null or @nota2 is not null)
	begin
		if(@notasub is not null)
		begin
			if(@nota1 <= @nota2 and @notasub >= @nota1)
			begin
				update dm
				set dm.media_final = (@notasub + @nota2)/2.0
				from disciplina_matricula dm
				join inserted i on dm.id = i.id
			end

			else if(@nota2 <= @nota1 and @notasub >= @nota2)
			begin
				update dm
				set dm.media_final = (@notasub + @nota1)/2.0
				from disciplina_matricula dm
				join inserted i on dm.id = i.id
			end
		end

		else
		begin
			update dm
			set dm.media_final = (@nota1 + @nota2)/2.0
			from disciplina_matricula dm
			join inserted i on dm.id = i.id
		end

		select @media = dm.media_final
		from disciplina_matricula dm
		join inserted i on dm.id = i.id;

		if(@media < 5)
		begin
			update dm
				set dm.Situacao = 'Reprovado por Nota'
				from disciplina_matricula dm
				join inserted i on dm.id = i.id
		end
	
		else if(@media < 7)
		begin
			update dm
				set dm.Situacao = 'Recuperacao'
				from disciplina_matricula dm
				join inserted i on dm.id = i.id
		end
	end
	
end




--TESTANDO ALUNO
delete from Aluno
where nome = 'ana'

insert into Aluno
values('04723030','Ana','55577733322')

select * from aluno;

--TESTANDO DISCIPLINA MATRICULA
select * from Disciplina_matricula;

delete from disciplina_matricula
where codigo_matricula = '19102' and sigla_disciplina = 'BD1';

insert into disciplina_matricula(codigo_matricula, sigla_disciplina)
values('19102','BD1')

update disciplina_matricula
set notasub = 4
where codigo_matricula = '19102' and sigla_disciplina = 'BD1';
