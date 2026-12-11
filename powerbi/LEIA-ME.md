# Power BI — como montar o dashboard

1. **Obter dados → Texto/CSV** → escolha `data/exames_ficticios.csv`.
2. Renomeie a tabela importada para `exames_ficticios` (é o nome usado nas medidas DAX abaixo). Em **Transformar dados (Power Query)**: confira `data_coleta` como Data e `tempo_liberacao_horas` como Decimal.
3. Crie estas 3 medidas DAX (guia do plano: Microsoft Learn em português):

```dax
Total de Exames = COUNTROWS(exames_ficticios)

Tempo Médio de Liberação (h) = AVERAGE(exames_ficticios[tempo_liberacao_horas])

% Alterados =
DIVIDE(
    CALCULATE(COUNTROWS(exames_ficticios), exames_ficticios[alterado] = "sim"),
    COUNTROWS(exames_ficticios)
)
```

4. Visuais sugeridos: volume por dia (linha), volume por setor (barra), % alterados por exame (barra), tempo médio por setor (barra) e tabela do Top 5 exames.
5. Filtros (segmentação de dados): setor, período (`data_coleta`) e exame.
6. Salve o `.pbix` e suba um print na pasta do repo — é o que vai para o LinkedIn no Mês 3.
