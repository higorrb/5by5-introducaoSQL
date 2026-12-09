CREATE DATABASE Higor;

USE Higor;

CREATE TABLE Agenda (
	Nome varchar(50) NOT NULL,
	Endereco varchar(150) NULL,
	Telefone nvarchar(11) NOT NULL
);

SELECT * FROM Agenda;

ALTER TABLE Agenda ADD 
	Email varchar;

Alter table Agenda Alter
	Column Email varchar(100);

/*se passar todos os valores no VALUES nao precisa determinar as colunas antes*/
INSERT INTO Agenda
VALUES('Daniel Vorcaro','av faria lima, 151', 190, '');

insert into Agenda
values ('Fabricio', 'Rua 9 julho 123', '99877-3231','fabricio@uol.com.br');

insert into Agenda (Telefone, Nome, Email, Endereco)
values ('99790-9898', 'Fabricio', 'fabricio@uol.com.br','Rua 9 julho 123');

insert into Agenda 
(Telefone, Nome)
Values('99898-9090', 'Julio')

Delete from Agenda
where Email is NULL and Nome = 'Daniel Vorcaro';

Update Agenda 
set Endereco = 'Rua das Bromelias, 666', email = 'maria666@email.com.br'
where nome = 'Daniel Vorcaro';

/*-------SELECT---------*/
select nome as 'Nome do Contato', telefone /*usar AS para renomear a coluna na hora de mostrar*/
from agenda
order by telefone asc,nome desc; 
/*existe o ASC para ascendente e DESC para descendente */
/*pode ser ordenado por campo,ORDER BY 1(primeira coluna), 2(segunda coluna)...*/

SELECT nome, telefone
from Agenda
where nome = 'higor' /*usar where com select*/

select nome, telefone
from Agenda
where nome like '%fab%' /*Usando o like para encontrar partes de atributos*/

sp_help Agenda;
