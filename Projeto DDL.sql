-- É um comentario
/*
Comentario de multiplas linhas!
*/

-- DDL - Criar - Create (Schema , Tabela)
CREATE SCHEMA clinica;

-- TABLE <SCHEMA>.<NOME_DA_TABELA>
CREATE TABLE clinica.medico (
	-- informar colunas
	-- NOME_DA_COLUNA TIPO_DA_COLUNA
	-- PRIMERY KEY  - CHAVE PRIMARIA
	-- GENERATED ALWAYS AS IDENTITY -  A CHAVE PRIMARIA
	-- É CRIADA AUTOMATICAMENTE
	id_medico INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
	nome TEXT NOT NULL,
	crm TEXT NOT NULL,
	especialidade TEXT NOT NULL
);
CREATE TABLE clinica.paciente (
id_paciente INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
nome TEXT NOT NULL,
idade INT NOT NULL,
data_nascimento DATE NOT NULL
);
CREATE TABLE clinica.clinica (
id_clinica INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
nome TEXT NOT NULL,
descricaon TEXT NOT NULL,
endereco TEXT
);
CREATE TABLE clinica.consulta (
id_consulta INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
data TIMESTAMPTZ NOT NULL,
valor NUMERIC (10, 4),
id_medico INT NOT NULL,
FOREIGN KEY (id_medico) REFERENCES clinica.medico(id_medico),
id_clinica INT NOT NULL,
FOREIGN KEY (id_clinica) REFERENCES clinica.clinica(id_clinica),
id_paciente INT NOT NULL,
FOREIGN KEY (id_paciente) REFERENCES clinica.paciente(id_paciente)
);

-- ALTER - Alterar Tabela
ALTER TABLE clinica.paciente
ADD COLUMN cpf VARCHAR(14) UNIQUE;
-- UNIQUE - Impede que seja cadastrado
-- algo que ja existe no banco

ALTER TABLE clinica.paciente
DROP COLUMN cpf;

-- Renomear Coluna
ALTER TABLE clinica.novopaciente
RENAME TO paciente;

-- TRUNCATE - Limpa a Tabela
-- TRUNCATE TABLE clinica.consulta;
-- RESTART IDENTITY;
-- RESTART IDENTITY - Reinicia a Sequencia

-- Apagar Tabela - DROP
/*
DROP TABLE clinica.consulta;
DROP TABLE clinica.clinica;
DROP TABLE clinica.medico;
DROP TABLE clinica.paciente;
*/
CREATE SCHEMA ecommerce;

CREATE TABLE ecommerce.cliente (
id_cliente INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
nome_completo TEXT NOT NULL,
email TEXT NOT NULL,
senha TEXT NOT NULL,
telefone TEXT NOT NULL,
data_cadastro TIMESTAMPTZ
);

CREATE TABLE ecommerce.pedido (
id_pedido INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
id_cliente INT NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES ecommerce.cliente(id_cliente),
data_pedido TIMESTAMPTZ,
valor_total NUMERIC (20,4),
status TEXT NOT NULL
);

 CREATE TABLE ecommerce.item(
id_item INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
id_pedido INT NOT NULL,
FOREIGN KEY (id_pedido) REFERENCES ecommerce.pedido(id_pedido),
id_produto INT NOT NULL,
FOREIGN KEY (id_produto) REFERENCES ecommerce.produto(id_produto),
quantidate INT NOT NULL
);

CREATE TABLE ecommerce.produto(
id_produto INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
nome_produto TEXT NOT NULL,
descricao TEXT NOT NULL,
preco NUMERIC(8,5),
estoque_disponivel INT NOT NULL,
imagem_url TEXT NOT NULL
);
CREATE TABLE ecommerce.pagamento(
id_pagamento INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
id_produto INT NOT NULL,
FOREIGN KEY (id_produto) REFERENCES ecommerce.produto(id_produto),
forma_pagamento TEXT NOT NULL,
status TEXT NOT NULL,
data_pagamento TIMESTAMPTZ
);