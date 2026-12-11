# 📊 Dashboard de Exames Laboratoriais

Projeto de **Dados em Saúde** de Gabriel Land Vieira — biomédico desde 2022 e formado em ADS, GitHub [@LandGabriel](https://github.com/LandGabriel). A ideia é juntar os dois lados: quem conhece a rotina do laboratório hospitalar e sabe transformar essa rotina em indicadores com SQL, Python e Power BI.

> ⚠️ **Dados 100% fictícios.** Nenhum dado real de paciente. IDs (`PAC-001`…), datas e valores foram gerados para estudo — adequado à LGPD por construção.

## O problema

Um laboratório hospitalar precisa responder, todo dia, sem planilha manual:

1. Quantos exames foram feitos por dia e por setor?
2. Quanto tempo, em média, o laudo demora para ser liberado?
3. Qual é a taxa de resultados alterados — e onde ela concentra?
4. Quais são os exames mais solicitados?
5. Há atraso acima do SLA de liberação?

## Os 5 KPIs do dashboard

| KPI | Definição | Onde calcular |
| --- | --- | --- |
| Volume de exames | Contagem de exames por dia / setor | `sql/consultas_kpi.sql` (Q1) |
| Tempo médio de liberação | Média de `tempo_liberacao_horas` | Q2 |
| % de alterados | `alterado = 'sim'` / total | Q3 |
| Top 5 exames | Exames mais solicitados | Q4 |
| Atraso / SLA | Exames com liberação > 24h | Q5 |

## Estrutura

```
dashboard-exames/
├── README.md
├── data/
│   ├── exames_ficticios.csv      # 200 exames fictícios, 10/11 a 10/12/2026
│   └── dicionario_dados.md
├── sql/
│   ├── schema.sql                # tabela exames_ficticios (espelha o CSV)
│   └── consultas_kpi.sql         # as 5 consultas dos KPIs
├── python/
│   └── analise_inicial.py        # análise com pandas: volume, top exames, tempo
└── powerbi/
    └── LEIA-ME.md                # como importar o CSV e as 3 medidas DAX
```

## Como começar (15 minutos)

1. Abra `data/exames_ficticios.csv` no Excel / Power BI.
2. No SQLite, rode `sql/schema.sql`, importe o CSV (instruções no fim do arquivo) e rode `sql/consultas_kpi.sql`.
3. Rode `python python/analise_inicial.py` (precisa de `pandas`) para ver os insights abaixo.
4. No Power BI, siga `powerbi/LEIA-ME.md` e monte o dashboard com filtros por setor, período e exame.

## 3 insights da base fictícia (200 exames, 10/11–10/12/2026)

- **Volume:** Enfermaria (45) e Emergência (42) concentram a demanda; PCR (32) e Glicemia de jejum (31) são os exames mais solicitados.
- **Tempo de liberação:** média de 25,9h, com 108 exames (54%) acima de 24h e o maior tempo médio na Enfermaria (27,7h). Como os tempos fictícios foram gerados de 2h a 48h, esse número é ilustrativo para treinar o KPI — não é um SLA real de laboratório.
- **Alterados:** 14,5% no geral, com concentração em Hemoglobina glicada (28,6% dos seus exames) — numa base real, seria o ponto de conversa com a gestão sobre triagem e repetição.

## Próximos passos

- [ ] Importar o CSV no Power BI e publicar o 1º dashboard
- [ ] Printar o dashboard e documentar os visuais aqui
- [ ] Modelagem normalizada (pacientes, coletas, resultados) como projeto seguinte
- [ ] Análise de indicadores hospitalares (permanência, custo por exame) com anonimização e LGPD
