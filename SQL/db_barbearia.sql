create table clientes (
id SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(255) NOT NULL,
telefone NUMERIC NOT NULL
);

create table barbeiros (
id SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
especialidade VARCHAR(255) NOT NULL
);

create table servicos (
id SERIAL PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
preco NUMERIC NOT NULL,
descricao VARCHAR(100) NOT NULL
);

create table agendamentos (
id SERIAL PRIMARY KEY,
id_cliente INTEGER NOT NULL,
id_barbeiro INTEGER NOT NULL,
id_servico INTEGER NOT NULL,
data DATE NOT NULL,
horario TIME NOT NULL,

CONSTRAINT unico_horario_barbeiro UNIQUE (id_barbeiro, data, horario),

FOREIGN KEY (id_cliente) REFERENCES clientes(id),
FOREIGN KEY (id_barbeiro) REFERENCES barbeiros(id),
FOREIGN KEY (id_servico) REFERENCES servicos(id)
);