-- FOCO PMMG 2027 | lote 10 | CBMMG CFSd BM 2027, Edital nº 10/2026, Prova Tipo A.
-- Aplicação: 26/07/2026 (cronograma oficial, Anexo I do Edital nº 10/2026).
-- Banca: IDECAN. Cargo: Soldado Bombeiro Militar (CFSd BM).
-- Caderno oficial Tipo A:
-- https://bombeiros.mg.gov.br/storage/files/shares/cse/10100%20-%20SOLDADO%20BOMBEIRO%20MILITAR%20%28CFSD%20BM%29%20-%20TIPO%20A%20-%20ok.pdf
-- Gabarito DEFINITIVO, Ato nº 13.247/2026, publicado em 19/08/2026, anexo p. 4:
-- https://bombeiros.mg.gov.br/storage/files/shares/cse/Aviso%20282.pdf#page=4
-- A tabela oficial do Tipo A contém respostas para todas as questões 1–50, sem marcação de anulação.
-- Incluídas Q1–Q10 (Português) e Q11, Q12, Q14, Q15 (Raciocínio Lógico-Matemático).
-- Q13 (matriz/figura) foi deliberadamente EXCLUÍDA porque a inspeção textual não permite
-- validar todos os dados visuais e a classificação com segurança nesta rodada.
-- Não há transcrição de enunciados/alternativas; estudante consulta o caderno oficial.
-- Explicações curtas abaixo são comentários pedagógicos originais derivados da estrutura do item.
-- Dificuldade não aferida. Idempotente por chave natural e PK; não toca tentativas/XP.

WITH batch(n, subject, topic, letter, explanation) AS (
 VALUES
  (1,'Português','Interpretação — tese central','A','A tese relaciona as apostas online à vulnerabilidade socioeconômica: deixam de ser mero lazer e passam a converter necessidade em risco e lucro para as plataformas.'),
  (2,'Português','Interpretação — inferência','B','Os relatos particulares são apresentados como exemplos de um padrão estrutural mais amplo, não como casos isolados ou exclusivamente individuais.'),
  (3,'Português','Tipologia textual — artigo de opinião','C','Predomina a argumentação de um artigo de opinião; os episódios narrados funcionam como exemplificação para sustentar a tese social.'),
  (4,'Português','Acentuação e ortografia — Acordo Ortográfico','D','A alternativa correta aplica a regra de junção de prefixo terminado em vogal com segundo elemento iniciado por vogal diferente, sem hífen, nos exemplos indicados.'),
  (5,'Português','Coesão referencial — anáfora','A','“Essa frase” retoma conteúdo anteriormente apresentado, sintetizando a ideia e promovendo progressão textual por referência anafórica.'),
  (6,'Português','Tempos verbais — valor aspectual','D','O pretérito perfeito “ouvi” apresenta evento concluído; o valor iterativo decorre do adjunto “repetidamente”, não de tempo composto.'),
  (7,'Português','Período composto — subordinação','C','A oração introduzida por “Embora” é adverbial concessiva; a oração “que se dedicaram...” restringe o referente “alunos”.'),
  (8,'Português','Sintaxe — coordenação e objetos diretos','B','“Lucro rápido” caracteriza o substantivo “lucro”; os termos “o jovem”, “o pai de família” e “o orçamento doméstico” são objetos diretos coordenados dos verbos.'),
  (9,'Português','Pontuação — zeugma e paralelismo','A','Na sequência “Aos programadores, cabe o código; à máquina, o processamento”, há elipse do verbo “caber” no segundo membro e paralelismo entre as construções.'),
  (10,'Português','Reescrita — equivalência semântica','C','“Malgrado” e “a despeito de” preservam a relação concessiva; a reformulação mantém a oposição entre a suposição dos entusiastas e a natureza estatística da IA.'),
  (11,'Raciocínio Lógico-Matemático','Conjuntos — inclusão-exclusão','D','Pela inclusão-exclusão, a união é 280+200+150−120−80−90+50=390. Como foram entrevistadas 400 pessoas, 10 não usaram nenhuma das três tecnologias.'),
  (12,'Raciocínio Lógico-Matemático','Sequências — padrão alternado','A','O padrão alterna multiplicar por 3 e subtrair 1: 2→6→5→15→14→42→41; portanto, o próximo termo é 41×3=123.'),
  (14,'Raciocínio Lógico-Matemático','Raciocínio lógico — ordenação de posições','C','Com o relógio na quarta posição, o celular antes dele, a chave fora da primeira posição e o livro à direita da chave, a única ordem possível é celular, chave, livro, relógio. A segunda posição é a chave.'),
  (15,'Raciocínio Lógico-Matemático','Porcentagem — taxa de conversão','B','3,5% de 12.800 = 0,035×12.800 = 448 compras.')
), prepared AS (
 SELECT n,subject,topic,letter,explanation,
  'FP27-REAL-CBMG26-A-'||lpad(n::text,2,'0') AS question_id,
  'CFSd BM 2027 · Edital CBMMG 10/2026 · Prova Tipo A' AS exam_name,
  'https://bombeiros.mg.gov.br/storage/files/shares/cse/10100%20-%20SOLDADO%20BOMBEIRO%20MILITAR%20%28CFSD%20BM%29%20-%20TIPO%20A%20-%20ok.pdf' AS exam_url,
  'https://bombeiros.mg.gov.br/storage/files/shares/cse/Aviso%20282.pdf#page=4' AS key_url
 FROM batch
)
INSERT INTO public.questions
 (id,subject,topic,origin,source_label,year,stem,options,answer,explanation,
  difficulty,review_status,is_active,source_exam,source_role,source_board,source_year,
  source_question_number,source_url,answer_key_url,source_verified_at)
SELECT
 question_id,subject,topic,'real',
 'CBMMG · IDECAN · CFSd BM 2027 · Tipo A',2026,
 'Questão '||n||' da prova original CFSd BM 2027, Tipo A (Edital CBMMG nº 10/2026). Consulte o enunciado, tabelas/figuras (quando houver) e as quatro alternativas no caderno oficial pelo link desta questão. Em seguida, selecione aqui a mesma letra.',
 '["Alternativa A do PDF original","Alternativa B do PDF original","Alternativa C do PDF original","Alternativa D do PDF original"]'::jsonb,
 ascii(letter)-ascii('A'),explanation,
 'Não aferida','referencia_oficial_sem_transcricao',true,
 exam_name,'Soldado Bombeiro Militar','IDECAN',2026,n,exam_url,key_url,
 '2026-12-23T08:39:31-03:00'::timestamptz
FROM prepared p
WHERE NOT EXISTS (
 SELECT 1 FROM public.questions q
 WHERE q.origin='real'
   AND q.source_exam=p.exam_name
   AND q.source_role='Soldado Bombeiro Militar'
   AND q.source_board='IDECAN'
   AND q.source_year=2026
   AND q.source_question_number=p.n
)
ON CONFLICT (id) DO NOTHING;
