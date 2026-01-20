 1. Listar todos os beneficiários ativos

SELECT
    id_beneficiario,
    nome,
    status
FROM beneficiarios
WHERE status = 'ATIVO';

 2. Beneficiários que NÃO possuem cobertura parao procedimento "EXAME_HEMOGRAMA"

SELECT
    b.id_beneficiario,
    b.nome
FROM beneficiarios b
WHERE NOT EXISTS (
    SELECT 1
    FROM coberturas c
    JOIN procedimentos p
      ON c.id_procedimento = p.id_procedimento
    WHERE c.id_plano = b.id_plano
      AND p.nome_procedimento = 'EXAME_HEMOGRAMA'
);

 3. Total de autorizações por tipo de exame em um período

     p.nome_procedimento AS tipo_exame,
    COUNT(a.id_autorizacao) AS total_autorizacoes
FROM autorizacoes a
JOIN procedimentos p
  ON a.id_procedimento = p.id_procedimento
WHERE a.data_autorizacao BETWEEN DATE '2024-01-01'
                            AND DATE '2024-12-31'
GROUP BY p.nome_procedimento
ORDER BY total_autorizacoes DESC;