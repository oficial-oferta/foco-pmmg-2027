-- FOCO PMMG 2027 | lote 9 | PMMG CFSd QPPM/2019, Edital DRH/CRS 06/2018, Tipo A.
-- Aplicação: 02/09/2018. Órgão/banca: CRS/PMMG.
-- Caderno oficial CRS/PMMG (cópia documental): https://arquivos.qconcursos.com/prova/arquivo_prova/58799/pm-mg-2018-pm-mg-soldado-da-policia-militar-prova.pdf
-- Gabarito oficial CRS/PMMG, datado de 03/09/2018, com Nota Técnica 07/2018 (01/10/2018):
-- https://arquivos.qconcursos.com/prova/arquivo_gabarito/58799/pm-mg-2018-pm-mg-soldado-da-policia-militar-gabarito.pdf
-- Questão 27 foi ANULADA pela Nota Técnica 07/2018 e permanece excluída.
-- Q31 teve recurso INDEFERIDO; a nota confirma a classificação do item em Estatística/variações percentuais.
-- Q7, Q8, Q10 (Português) e Q29-Q32 (Estatística/RLM) são referências sem transcrição.
-- Gabarito final conferido: Q7=B, Q8=C, Q10=D, Q29=D, Q30=A, Q31=B, Q32=C.
-- Dificuldade não aferida; comentário pedagógico individual pendente. Idempotente e não altera histórico/XP.

WITH batch(n, subject, topic, letter) AS (
 VALUES
  (7,  'Português', 'Mas — adversativa', 'B'),
  (8,  'Português', 'Semântica', 'C'),
  (10, 'Português', 'Advérbios', 'D'),
  (29, 'Raciocínio Lógico-Matemático', 'Estatística', 'D'),
  (30, 'Raciocínio Lógico-Matemático', 'Interpretação de tabela', 'A'),
  (31, 'Raciocínio Lógico-Matemático', 'Estatística', 'B'),
  (32, 'Raciocínio Lógico-Matemático', 'Média ponderada', 'C')
), prepared AS (
 SELECT
  n, subject, topic, letter,
  'FP27-REAL-PMMG18-A-' || lpad(n::text,2,'0') AS question_id,
  'CFSd QPPM/2019 · Edital DRH/CRS 06/2018 · Prova Tipo A' AS exam_name,
  'https://arquivos.qconcursos.com/prova/arquivo_prova/58799/pm-mg-2018-pm-mg-soldado-da-policia-militar-prova.pdf' AS exam_url,
  'https://arquivos.qconcursos.com/prova/arquivo_gabarito/58799/pm-mg-2018-pm-mg-soldado-da-policia-militar-gabarito.pdf' AS key_url
 FROM batch
)
INSERT INTO public.questions
 (id,subject,topic,origin,source_label,year,stem,options,answer,explanation,
  difficulty,review_status,is_active,source_exam,source_role,source_board,source_year,
  source_question_number,source_url,answer_key_url,source_verified_at)
SELECT
 question_id, subject, topic, 'real',
 'PMMG · CRS · CFSd QPPM/2019 · Tipo A', 2018,
 'Questão '||n||' da prova original CFSd QPPM/2019, Tipo A (Edital DRH/CRS 06/2018). Consulte o enunciado, tabelas/gráficos (quando houver) e as quatro alternativas no PDF original. Em seguida, selecione aqui a mesma letra.',
 '["Alternativa A do PDF original","Alternativa B do PDF original","Alternativa C do PDF original","Alternativa D do PDF original"]'::jsonb,
 ascii(letter)-ascii('A'),
 'Gabarito oficial CRS/PMMG, datado de 03/09/2018, conferido com a Nota Técnica 07/2018 quando aplicável: alternativa '||letter||'. Referência documental sem transcrição do enunciado ou alternativas. Comentário pedagógico individual ainda não validado.',
 'Não aferida','referencia_oficial_sem_transcricao',true,
 exam_name,'Soldado QPPM','CRS/PMMG',2018,n,exam_url,key_url,
 '2026-12-22T08:20:00-03:00'::timestamptz
FROM prepared p
WHERE NOT EXISTS (
 SELECT 1 FROM public.questions q
 WHERE q.origin='real'
   AND q.source_exam=p.exam_name
   AND q.source_role='Soldado QPPM'
   AND q.source_board='CRS/PMMG'
   AND q.source_year=2018
   AND q.source_question_number=p.n
)
ON CONFLICT (id) DO NOTHING;
