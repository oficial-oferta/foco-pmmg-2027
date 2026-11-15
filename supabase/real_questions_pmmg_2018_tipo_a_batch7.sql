-- Foco PMMG 2027 | lote 7 | PMMG CFSd QPPM/2019, aplicada 02/09/2018, prova TIPO A.
-- Caderno: https://vanguardamilitar.com/download/1612/
-- Gabarito oficial CRS/PMMG de 03/09/2018 e Nota Técnica 07/2018 de 01/10/2018 (recursos indeferidos nas questões selecionadas):
-- https://vanguardamilitar.com/download/1664/
-- Conferidos: questões 1-6 e 9, alternativas D,C,A,C,B,D,A, respectivamente.
-- Somente itens com recurso expressamente indeferido na Nota Técnica 07/2018; sem anulações nessas sete.
-- Sem reprodução de enunciados nem alternativas; referência ao caderno original.
-- Idempotente: não altera IDs preexistentes, respostas, tentativas, progresso ou XP.
WITH batch(n,topic,pdf_page,letter,difficulty,commentary) AS (
 VALUES
 (1,'Interpretação — inferência',4,'D','Média','A comissão esclareceu que a rotina cotidiana do protagonista contrasta com seu comportamento imprevisível e reprovável; recurso indeferido na Nota Técnica 07/2018.'),
 (2,'Interpretação — inferência',4,'C','Média','A comissão relaciona a escolha de local isolado e a indiferença à vítima ao desprezo pelas pessoas e à transgressão; recurso indeferido.'),
 (3,'Elementos da narrativa — clímax',5,'A','Fácil','O trecho descreve o ponto de maior tensão do conflito, imediatamente anterior ao desfecho; a comissão manteve a resposta e indeferiu o recurso.'),
 (4,'Interpretação — inferência',5,'C','Média','A análise do texto completo mostra que o personagem associa o automóvel e sua habilidade de condução à sensação de poder; recurso indeferido.'),
 (5,'Interpretação — inferência',5,'B','Média','O distanciamento emocional do protagonista em relação à rotina familiar caracteriza isolamento e fragmentação; recurso indeferido.'),
 (6,'Interpretação — inferência',6,'D','Fácil','A pergunta exige identificar a inferência da esposa, não a motivação real do marido. Ela interpreta o passeio como alívio do estresse; recurso indeferido.'),
 (9,'Colocação pronominal',7,'A','Média','A comissão confirma a ênclise em “troquei-os” e rejeita as demais colocações dos pronomes átonos; recurso indeferido.')
)
INSERT INTO public.questions
(id,subject,topic,origin,source_label,year,stem,options,answer,explanation,difficulty,review_status,is_active,source_exam,source_role,source_board,source_year,source_question_number,source_url,answer_key_url,source_verified_at)
SELECT 'FP27-REAL-PMMG18-A-'||lpad(n::text,2,'0'),'Português',topic,'real',
'PMMG · CRS · CFSd QPPM/2019 · Tipo A',2018,
'Questão '||n||' da prova Tipo A PMMG CFSd QPPM/2019, aplicada em 02/09/2018. Consulte o enunciado e as alternativas no PDF original e selecione a mesma letra no aplicativo.',
'["Alternativa A do PDF","Alternativa B do PDF","Alternativa C do PDF","Alternativa D do PDF"]'::jsonb,
ascii(letter)-ascii('A'),commentary,difficulty,'referencia_oficial_sem_transcricao',true,
'CFSd QPPM/2019 · Edital DRH/CRS 06/2018 · Prova Tipo A',
'Soldado QPPM','CRS/PMMG',2018,n,
'https://vanguardamilitar.com/download/1612/#page='||pdf_page,
'https://vanguardamilitar.com/download/1664/',now()
FROM batch b
WHERE NOT EXISTS (
 SELECT 1 FROM public.questions q
 WHERE q.origin='real' AND q.source_year=2018
 AND q.source_question_number=b.n AND q.source_role='Soldado QPPM'
 AND q.source_exam ILIKE '%QPPM/2019%'
)
ON CONFLICT (id) DO NOTHING;