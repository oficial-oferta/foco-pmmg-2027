-- FOCO PMMG 2027 | lote 8 | PMMG CFSd QPPM/2017 - Interior, Prova Tipo A.
-- Edital DRH/CRS nº 18/2016; prova aplicada em 07/05/2017.
-- Caderno (cópia documental do caderno oficial CRS/PMMG):
-- https://arquivos.qconcursos.com/prova/arquivo_prova/54272/pm-mg-2017-pm-mg-soldado-2-classe-prova.pdf
-- Gabarito oficial DEFINITIVO CRS/PMMG, datado de 26/05/2017:
-- https://arquivos.qconcursos.com/prova/arquivo_gabarito/54272/pm-mg-2017-pm-mg-soldado-2-classe-gabarito.pdf
-- Questões incluídas: 1, 2, 5, 6, 7, 8, 9, 10 (Português) e 27, 28, 29, 30 (Noções de Estatística).
-- A questão 26 está explicitamente ANULADA no gabarito definitivo e foi excluída.
-- Só referências documentais: não reproduzir enunciados, figuras ou alternativas; ler no PDF original.
-- Dificuldade "Não aferida": não atribuir estimativa sem revisão pedagógica específica.
-- Idempotência: chave natural (prova/cargo/banca/ano/número) + ON CONFLICT(id) DO NOTHING.
-- Não altera IDs existentes, respostas, tentativas, progresso ou XP.

WITH batch(n, subject, topic, pdf_page, letter) AS (
 VALUES
  (1,'Português','Interpretação — tema central',3,'A'),
  (2,'Português','Interpretação — informação explícita',4,'C'),
  (5,'Português','Funções da linguagem',4,'C'),
  (6,'Português','Interpretação — informação explícita',4,'A'),
  (7,'Português','Coesão',5,'A'),
  (8,'Português','Discurso direto e indireto',5,'B'),
  (9,'Português','Conotação e denotação',5,'D'),
  (10,'Português','Polissemia',5,'C'),
  (27,'Raciocínio Lógico-Matemático','Estatística',12,'C'),
  (28,'Raciocínio Lógico-Matemático','Estatística',13,'C'),
  (29,'Raciocínio Lógico-Matemático','Interpretação de tabela',14,'B'),
  (30,'Raciocínio Lógico-Matemático','Média ponderada',14,'D')
), prepared AS (
 SELECT
  n, subject, topic, pdf_page, letter,
  'FP27-REAL-PMMG17-INT-A-'||lpad(n::text,2,'0') AS question_id,
  'CFSd QPPM/2017 - Interior · Edital DRH/CRS 18/2016 · Prova Tipo A' AS exam_name,
  'https://arquivos.qconcursos.com/prova/arquivo_prova/54272/pm-mg-2017-pm-mg-soldado-2-classe-prova.pdf#page='||pdf_page AS exam_url,
  'https://arquivos.qconcursos.com/prova/arquivo_gabarito/54272/pm-mg-2017-pm-mg-soldado-2-classe-gabarito.pdf' AS key_url
 FROM batch
)
INSERT INTO public.questions
 (id,subject,topic,origin,source_label,year,stem,options,answer,explanation,
  difficulty,review_status,is_active,source_exam,source_role,source_board,source_year,
  source_question_number,source_url,answer_key_url,source_verified_at)
SELECT
 question_id, subject, topic, 'real',
 'PMMG · CRS · CFSd QPPM/2017 - Interior · Tipo A', 2017,
 'Questão '||n||' da prova original CFSd QPPM/2017 - Interior, Tipo A. Consulte o enunciado, tabelas/gráficos (quando houver) e as quatro alternativas no PDF original pelo link desta questão. Em seguida, selecione aqui a mesma letra.',
 '["Alternativa A do PDF original","Alternativa B do PDF original","Alternativa C do PDF original","Alternativa D do PDF original"]'::jsonb,
 ascii(letter)-ascii('A'),
 'Gabarito oficial definitivo CRS/PMMG, publicado em 26/05/2017: alternativa '||letter||'. Esta linha é uma referência documental, sem transcrição do enunciado ou alternativas. Comentário pedagógico individual ainda não validado.',
 'Não aferida','referencia_oficial_sem_transcricao',true,
 exam_name,'Soldado QPPM','CRS/PMMG',2017,n,exam_url,key_url,
 '2026-12-21T08:03:21-03:00'::timestamptz
FROM prepared p
WHERE NOT EXISTS (
 SELECT 1
 FROM public.questions q
 WHERE q.origin='real'
   AND q.source_exam=p.exam_name
   AND q.source_role='Soldado QPPM'
   AND q.source_board='CRS/PMMG'
   AND q.source_year=2017
   AND q.source_question_number=p.n
)
ON CONFLICT (id) DO NOTHING;
