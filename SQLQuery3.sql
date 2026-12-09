use Higor2;

create table Pessoa
(
	id int identity(1,1) NOT NULL primary key,
	Nome varchar(50) NOT NULL,
	Email varchar(100),
	Cidade varchar(80) default 'Araraquara',
	Cpf char(14),

	--outro jeito de fazer uma primary key
	--constraint pk_pessoa primary key (id);
	constraint uq_cpf unique (cpf)

);

insert into Pessoa(Nome, cpf, Cidade)
values('Hian','555.787.039-10','Jaboticabal');

select * from Pessoa;

--PESSOA FONE--
create table Pessoa_fone(
	id int not null,
	fone char(11) not null,
	tipo varchar(10) not null,

	constraint pk_fone primary key(id,fone),
	constraint fk_fone_pessoa foreign key(id) references Pessoa(id)
);

select * from pessoa_fone;

insert into pessoa_fone
values(3,'33117187','trabalho');

select p.nome,pf.fone, pf.tipo
from Pessoa p join Pessoa_fone pf on p.id = pf.id;

select Pessoa.nome,Pessoa_fone.fone, Pessoa_fone.tipo
from Pessoa left join Pessoa_fone on Pessoa.id = Pessoa_fone.id;

select p.nome,pf.fone, pf.tipo
from Pessoa p right join Pessoa_fone pf on p.id = pf.id;

delete from pessoa_fone
where fone = '99090-3030';

delete from pessoa
where id = 1;