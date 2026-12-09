create table Aluno(
	RA char(9) not null,
	Nome varchar(100) Not NULL,
	CPF char(11) not null,

	constraint pk_Aluno primary key(RA),
	constraint uq_cpf unique (cpf)
);

create table Aluno_fone(
	RA char(9) not null,
	numero char(11) not null,
	tipo varchar(50),

	constraint pk_fone primary key (RA,numero),
	constraint fk_aluno_fone foreign key(ra) references Aluno(ra)
);

create table Matricula(
	Codigo char(5) not null,
	RA char(9) not null,
	Ano int not null,
	semestre int not null,
	Status varchar(20) not null default 'Ativo',

	constraint pk_matricula primary key(codigo),
	constraint uq_matricula unique(ra,ano,semestre),
	constraint fk_matricula_aluno foreign key(ra) references aluno(ra)
);


create table Disciplina_matricula(
	id int identity(1,1) not null,
	codigo_matricula char(5) not null,
	sigla_disciplina char(3) not null,
	Nota1 numeric(3,1) default null,
	Nota2 numeric(3,1) default null,
	NotaSub numeric(3,1) default null,
	media_final numeric(3,1) default null,
	faltas int not null default 0,
	Situacao varchar(20) not null default 'Aprovado',

	constraint pk_Discplina_matricula primary key(id),
	constraint uq_disciplina_matricula unique (codigo_matricula,sigla_disciplina),
	constraint fk_matricula foreign key(codigo_matricula) references Matricula(codigo),
	constraint fk_disciplina foreign key(sigla_disciplina) references Disciplina(sigla)

);

create table Disciplina(
	Sigla char(3) not null,
	Nome varchar(50) not null,
	Ementa varchar(200),
	Carga_horaria int not null,

	constraint pk_disciplina primary key(sigla)
);

select * from aluno;
select* from aluno_fone;
select * from matricula;
select * from disciplina;
select * from disciplina_matricula;

insert into Aluno
values('04723105', 'maria', '90003000235');

insert into Aluno_fone
values('04723105','3311-3030','comercial');

insert into disciplina
values('POO','Programação Orientada a Objetos','ementa de poo',100);

insert into matricula
values('19102','04723105',2026,1,'Ativo');

insert into Disciplina_matricula(codigo_matricula,sigla_disciplina,nota1,nota2,notasub,media_final,faltas,situacao)
values('19100','ING',6, 7, 8, (8+7)/2, 2,'Aprovado');

SELECT m.Codigo, a.ra, a.Nome, m.Ano, m.semestre
from Aluno a join Matricula m on a.ra = m.RA;

SELECT 
a.ra, 
a.Nome, 
a.CPF, 
m.Codigo, 
m.ano, 
m.semestre, 
m.Status, 
d.Sigla, 
d.nome as 'Disciplina', 
d.Carga_horaria, 
dm.faltas, 
100-dm.faltas as 'presenca', 
dm.nota1,
dm.nota2,
dm.NotaSub,
dm.media_final,
dm.Situacao
from Aluno a 
join Matricula m on a.ra = m.RA
join Disciplina_matricula dm on dm.codigo_matricula = m.Codigo
join Disciplina d on d.Sigla = dm.sigla_disciplina;



