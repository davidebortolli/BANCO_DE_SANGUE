CREATE DATABASE banco_sangue;
USE banco_sangue;

CREATE TABLE tipo_sanguineo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  tipo VARCHAR(5) NOT NULL
);

CREATE TABLE pessoa (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  cpf VARCHAR(14),
  data_nascimento DATE,
  telefone VARCHAR(20)
);

CREATE TABLE doador (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pessoa_id INT NOT NULL,
  tipo_sanguineo_id INT NOT NULL,
  peso DECIMAL(5,2),
  FOREIGN KEY (pessoa_id) REFERENCES pessoa(id),
  FOREIGN KEY (tipo_sanguineo_id) REFERENCES tipo_sanguineo(id)
);

CREATE TABLE paciente (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pessoa_id INT NOT NULL,
  tipo_sanguineo_id INT NOT NULL,
  FOREIGN KEY (pessoa_id) REFERENCES pessoa(id),
  FOREIGN KEY (tipo_sanguineo_id) REFERENCES tipo_sanguineo(id)
);

CREATE TABLE profissional (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pessoa_id INT NOT NULL,
  cargo VARCHAR(50),
  FOREIGN KEY (pessoa_id) REFERENCES pessoa(id)
);

CREATE TABLE doacao (
  id INT AUTO_INCREMENT PRIMARY KEY,
  doador_id INT NOT NULL,
  data_coleta DATE,
  volume_ml INT,
  FOREIGN KEY (doador_id) REFERENCES doador(id)
);

CREATE TABLE exame (
  id INT AUTO_INCREMENT PRIMARY KEY,
  doacao_id INT NOT NULL,
  resultado VARCHAR(20),
  observacoes TEXT,
  FOREIGN KEY (doacao_id) REFERENCES doacao(id)
);

CREATE TABLE componente (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(50) NOT NULL
);

CREATE TABLE bolsa_sangue (
  id INT AUTO_INCREMENT PRIMARY KEY,
  doacao_id INT NOT NULL,
  componente_id INT NOT NULL,
  tipo_sanguineo_id INT NOT NULL,
  codigo_barras VARCHAR(50),
  validade DATE,
  status VARCHAR(20),
  FOREIGN KEY (doacao_id) REFERENCES doacao(id),
  FOREIGN KEY (componente_id) REFERENCES componente(id),
  FOREIGN KEY (tipo_sanguineo_id) REFERENCES tipo_sanguineo(id)
);

CREATE TABLE transfusao (
  id INT AUTO_INCREMENT PRIMARY KEY,
  paciente_id INT NOT NULL,
  bolsa_id INT NOT NULL,
  profissional_id INT NOT NULL,
  data_transfusao DATE,
  volume_ml INT,
  FOREIGN KEY (paciente_id) REFERENCES paciente(id),
  FOREIGN KEY (bolsa_id) REFERENCES bolsa_sangue(id),
  FOREIGN KEY (profissional_id) REFERENCES profissional(id)
);

INSERT INTO tipo_sanguineo (tipo) VALUES
('O-'), ('O+'), ('A-'), ('A+'), ('B-'), ('B+'), ('AB-'), ('AB+');

INSERT INTO componente (nome) VALUES
('Hemácias'), ('Plasma'), ('Plaquetas'), ('Outro');