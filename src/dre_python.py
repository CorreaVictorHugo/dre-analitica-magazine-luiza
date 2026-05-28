from pathlib import Path

import pandas as pd
import pyodbc


BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data"

# String de conexao com SQL Server
conexao = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=.\SQLEXPRESS;"
    "DATABASE=dre_analytics;"
    "Trusted_Connection=yes;"
)

cursor = conexao.cursor()

def carregar_dre(arquivo_excel, ano_referencia):

    df = pd.read_excel(DATA_DIR / arquivo_excel, header=None)
    df.columns = ["conta", "valor"]

    df["conta"] = df["conta"].str.strip()
    df["conta"] = df["conta"].str.replace(r"\s+", " ", regex=True)
    df["conta"] = df["conta"].str.upper()

    cursor.execute("SELECT id_ano FROM dim_ano WHERE ano = ?", ano_referencia)
    id_ano = cursor.fetchone()[0]

    for index, row in df.iterrows():

        conta = row["conta"]
        valor = row["valor"]

        cursor.execute("""
            SELECT id_dre
            FROM dim_dre
            WHERE UPPER(LTRIM(RTRIM(conta))) = ?
        """, conta)
        

        resultado = cursor.fetchone()

        
        if resultado:
            id_dre = resultado[0]

            cursor.execute("""
                INSERT INTO fato_dre (id_ano, id_conta_dre, valor)
                VALUES (?, ?, ?)
            """, id_ano, id_dre, valor)

    conexao.commit()
    print(f"DRE {ano_referencia} carregada com sucesso!")

if __name__ == "__main__":
    carregar_dre("Nova_DRE_Magazine_Luiza_2023.xlsx", 2023)
    carregar_dre("Nova_DRE_Magazine_Luiza_2024.xlsx", 2024)

