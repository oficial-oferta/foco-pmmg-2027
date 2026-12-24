-- Foco PMMG 2027 | revisão pedagógica verificável | 24/12/2026
-- Revisa somente explicações de 17 referências CBMMG 2021/2023.
-- Cadernos oficiais e gabaritos pós-recurso conferidos:
-- 2021 Prova B: https://www.bombeiros.mg.gov.br/storage/files/303/QUESTO%CC%83ES%20CFSd-PROVA%20B.pdf
-- Gabarito 2021, Anexo B Ato 17.787/2021: https://www.bombeiros.mg.gov.br/storage/files/303/17787%20ANEXO%20B.pdf
-- 2023 Prova B: https://www.bombeiros.mg.gov.br/storage/files/302/2023/301A-301B%20-%20SOLDADO%202%C2%AA%20CLASSE%20F-M%20-%20T.%20-%20B.pdf
-- Gabarito 2023, Anexo B Ato 2.065/2023: https://novo.ibgpconcursos.com.br/rest/concurso/download/edital/9742/?file=site%2Fanexos%2F294%2FAviso+de+Publica%EF%BF%BD%EF%BF%BDo+n%EF%BF%BD+407+-+Ato+n%EF%BF%BD+2065+-+Anexo+B+-+Gabarito+Definitivo.pdf
-- Questão CBMMG 2021 Prova B Q08 foi deliberadamente deixada fora: a alternativa A (haver=existir)
-- e a alternativa D (haver=tempo decorrido) parecem ambas gramaticalmente corretas; exige análise editorial/recurso.
-- Atualiza explanation apenas; preserva ID, answer, tópico, tentativas, progresso e XP.
-- Idempotente: reaplicar define os mesmos textos.

WITH revised(id, explanation) AS (VALUES
('FP27-REAL-CBMG21-B-07','A alternativa B apresenta erro de concordância: “recorrer” rege a preposição “a” e, com índice de indeterminação do sujeito, o verbo fica na 3ª pessoa do singular: “Recorreu-se às fórmulas erradas”. O enunciado pede a construção incorreta. Gabarito definitivo da Prova B: B.'),
('FP27-REAL-CBMG21-B-11','No modelo anterior havia 26³ × 10⁴ placas; no Mercosul, 26⁴ × 10³. A razão entre o total novo e o antigo é (26⁴ × 10³)/(26³ × 10⁴)=26/10=13/5. Gabarito definitivo da Prova B: C.'),
('FP27-REAL-CBMG21-B-12','O ciclo completo dura 60+3+17=80 segundos. Às 8h30 passaram-se 1.800 s; às 8h31min20s, 1.880 s. Ambos deixam resto 40 na divisão por 80, portanto o semáforo está nos 60 segundos de verde nos dois instantes. Gabarito definitivo: C.'),
('FP27-REAL-CBMG21-B-13','De janeiro de 2020 a janeiro de 2030 há cinco períodos de dois anos. Com valorização composta de 3% em cada período, o valor é 150.000 × (1,03)^5. Gabarito definitivo: C.'),
('FP27-REAL-CBMG21-B-15','Os prejuízos formam uma PA: do 3º ao 9º mês, a variação mensal é [(-1.400)-(-3.500)]/6=350 reais. No 13º mês o resultado chega a zero; o primeiro mês com lucro é o 14º. Gabarito definitivo: B.'),
('FP27-REAL-CBMG21-B-16','A maior peça quadrada sem cortes tem lado mdc(600,540)=60 cm=0,6 m. Cada peça cobre 0,36 m²; 32,4 m² exigem 90 peças. Das 140 compradas, sobram 50, que cobrem 18 m². Gabarito definitivo: A.'),
('FP27-REAL-CBMG21-B-17','A probabilidade de acertar uma questão com quatro alternativas é 1/4. Para acertar as cinco questões independentes, multiplica-se: (1/4)^5. Gabarito definitivo: B.'),
('FP27-REAL-CBMG21-B-19','Há 180+120=300 funcionários fixos. Para 24.000 torcedores, são 120 profissionais de segurança: total 420. Para 60.000, são 300 profissionais de segurança: total 600. A razão é 420/600=0,7. Gabarito definitivo: D.'),
('FP27-REAL-CBMG21-B-20','O cone tem volume π×6²×6/3=72π m³. Cada concha semiesférica de raio 1 m comporta 2π/3 m³. Logo, 72π ÷ (2π/3)=108 viagens. Gabarito definitivo: B.'),
('FP27-REAL-CBMG23-B-03','No trecho citado, “africanos na China” é o sujeito simples da oração “foram discriminados”. A identificação sintática corresponde à alternativa B, mantida no gabarito definitivo da Prova B.'),
('FP27-REAL-CBMG23-B-11','A função C(x)=x²−80x+6000 é uma parábola com concavidade para cima. O custo mínimo ocorre no vértice: x=−b/(2a)=80/2=40 bombeiros. Gabarito definitivo: C.'),
('FP27-REAL-CBMG23-B-12','Convertem-se as medidas para metros: 2,4 m, 1,8 m e 5 m. A área da base triangular é (2,4×1,8)/2=2,16 m²; o volume é 2,16×5=10,8 m³=10.800 litros. Gabarito definitivo: B.'),
('FP27-REAL-CBMG23-B-13','O raio da área circular é 80 m. A área é 3,14×80²=20.096 m². Com ocupação de uma pessoa por 2 m², a lotação é 20.096/2=10.048 pessoas. Gabarito definitivo: D.'),
('FP27-REAL-CBMG23-B-14','O trabalho total é constante: 16 bombeiros×10 horas=160 homem-horas. Com 20 bombeiros, o tempo é 160/20=8 horas. Gabarito definitivo: A.'),
('FP27-REAL-CBMG23-B-15','Crescimento composto de 5% ao ano por 25 anos: 2.000.000×(1,05)^25. Usando o fator fornecido no enunciado (3,3864), resulta 6.772.800 habitantes, aproximadamente 6,8 milhões. Gabarito definitivo: D.'),
('FP27-REAL-CBMG23-B-17','Em juros simples, M=10.000×(1+0,01×120)=22.000, isto é, 2,2 vezes o capital. Para juros compostos no mesmo prazo, (1+i)^120=2,2; portanto i=2,2^(1/120)−1. Gabarito definitivo: C.'),
('FP27-REAL-CBMG23-B-19','Pela lei dos cossenos, o terceiro lado²=30²+20²−2×30×20×cos60°=700; logo, o lado mede 10√7≈26,5 m. O perímetro é aproximadamente 76,5 m e o custo, R$ 7.650. Gabarito definitivo: B.')
)
UPDATE public.questions q
SET explanation=r.explanation
FROM revised r
WHERE q.id=r.id AND q.origin='real' AND q.is_active=true;
