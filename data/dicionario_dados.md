# Dicionário de dados — `exames_ficticios.csv` (200 linhas, fictícias)

| Coluna | Tipo | Descrição |
| --- | --- | --- |
| `id_exame` | texto | Identificador do exame, `EX-0001` a `EX-0200` |
| `id_paciente_ficticio` | texto | ID anonimizado, `PAC-001` a `PAC-080` — sem nome, CPF ou dado real |
| `data_coleta` | data (AAAA-MM-DD) | Data da coleta, de 2026-11-10 a 2026-12-10 |
| `setor` | texto | Emergência, Ambulatório, Enfermaria, UTI ou Centro Cirúrgico |
| `exame` | texto | Hemácias, Glicemia de jejum, Colesterol total, TSH, Creatinina, Hemoglobina glicada, PCR ou Urina tipo I |
| `unidade` | texto | Unidade do valor (mg/dL, milhões/mm³, mUI/L, %, mg/L ou —) |
| `valor` | número/texto | Resultado fictício; "Normal"/"Alterado" só para Urina tipo I |
| `valor_referencia` | texto | Faixa de referência fictícia usada para definir `alterado` |
| `alterado` | sim/não | `sim` quando o valor está fora da faixa de referência |
| `tempo_liberacao_horas` | número | Horas entre coleta e liberação do laudo (2h a 48h) |
| `status` | texto | Sempre `liberado` nesta base inicial |

**Regra de qualidade:** nenhum nome, documento ou dado identificável. Se um dia usar dados reais, anonimize antes de subir ao GitHub (LGPD).
