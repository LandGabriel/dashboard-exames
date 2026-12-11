"""Análise inicial — Dashboard de Exames (dados fictícios).

Uso:  python analise_inicial.py
Requer: pandas  (pip install pandas)
Lê:     ../data/exames_ficticios.csv
Imprime: volume por dia, exames mais pedidos e tempo médio de liberação.
"""
from pathlib import Path

import pandas as pd

CSV = Path(__file__).resolve().parent.parent / "data" / "exames_ficticios.csv"

df = pd.read_csv(CSV, parse_dates=["data_coleta"])

print(f"Total de exames: {len(df)}")
print(f"Período: {df['data_coleta'].min().date()} a {df['data_coleta'].max().date()}")
print(f"% alterados: {100 * (df['alterado'] == 'sim').mean():.1f}%")
print(f"Tempo médio de liberação: {df['tempo_liberacao_horas'].mean():.1f}h")
print(f"Acima de 24h: {(df['tempo_liberacao_horas'] > 24).sum()} exames")
print("\n— Volume por setor —")
print(df.groupby("setor").size().sort_values(ascending=False))
print("\n— Top 5 exames —")
print(df["exame"].value_counts().head(5))
print("\n— Tempo médio de liberação por setor —")
print(df.groupby("setor")["tempo_liberacao_horas"].mean().round(1).sort_values(ascending=False))
print("\n— % alterados por exame —")
print((df.groupby("exame")["alterado"].apply(lambda s: 100 * (s == "sim").mean()).round(1).sort_values(ascending=False)))
