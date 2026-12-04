-- Empresas pedidas pelo financeiro (nov/2026): Big King, Queen, Ultra King, Mega King e Baronesa.
-- Cartões CNPJ. Idempotente por CNPJ.

BEGIN;

INSERT INTO finance.empresas (apelido, razao_social, cnpj, endereco, cidade, cep, tipo, ativo)
SELECT v.apelido, v.razao_social, v.cnpj, v.endereco, v.cidade, v.cep, v.tipo, true
FROM (
  VALUES
    (
      'BIG KING',
      'BIG KING ASSESSORIA LTDA',
      '69508547000170',
      'Q SHIS QI 5 CC S/N BLOCO A LOJA 15 SALA 07 EDIF GILBERTO SALOMAO',
      'Brasília',
      '71615907',
      'holding'
    ),
    (
      'QUEEN',
      'QUEEN ASSESSORIA E CONSULTORIA EMPRESARIAL LTDA',
      '69248463000173',
      'Q SHIS QI 5 CC S/N BLOCO A LOJA 15 EDIF GILBERTO SALOMAO',
      'Brasília',
      '71615907',
      'holding'
    ),
    (
      'ULTRA KING',
      'ULTRA KING ASSESSORIA LTDA',
      '69330797000191',
      'Q SHIS QI 5 CC S/N BLOCO A LOJA 15 SALA 02',
      'Brasília',
      '71615907',
      'holding'
    ),
    (
      'MEGA KING',
      'MEGA KING ASSESSORIA LTDA',
      '69750886000197',
      'Q SHIS QI 5 CC S/N BLOCO A LOJA 15 SALA 03',
      'Brasília',
      '71615907',
      'holding'
    ),
    (
      'BARONESA',
      'BARONESA ALVIM COMERCIO DE ALIMENTOS LTDA',
      '68717094000158',
      'AV TRINDADE QUADRA GLEBA LOTE 01 ESTACIONAMENTO 001, 1851',
      'Goiânia',
      '74496250',
      'loja'
    )
) AS v(apelido, razao_social, cnpj, endereco, cidade, cep, tipo)
WHERE NOT EXISTS (
  SELECT 1 FROM finance.empresas e WHERE regexp_replace(COALESCE(e.cnpj, ''), '\D', '', 'g') = v.cnpj
);

COMMIT;
