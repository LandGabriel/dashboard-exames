-- Schema — Dashboard de Exames (SQLite / PostgreSQL)
-- Tabela plana que espelha data/exames_ficticios.csv (dados 100% fictícios).
-- É sobre ela que sql/consultas_kpi.sql roda.
-- A modelagem normalizada (pacientes/coletas/resultados) é o Projeto 2.

CREATE TABLE IF NOT EXISTS exames_ficticios (
    id_exame TEXT PRIMARY KEY,
    id_paciente_ficticio TEXT NOT NULL,
    data_coleta DATE NOT NULL,
    setor TEXT NOT NULL,
    exame TEXT NOT NULL,
    unidade TEXT,
    valor TEXT,
    valor_referencia TEXT,
    alterado TEXT CHECK (alterado IN ('sim', 'não')),
    tempo_liberacao_horas REAL,
    status TEXT DEFAULT 'liberado'
);

-- Importação no SQLite (a partir da raiz do repo):
--   .mode csv
--   .import --skip 1 data/exames_ficticios.csv exames_ficticios
