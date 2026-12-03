import os
import sys
import time
import psycopg2
from pathlib import Path
from datetime import datetime, timezone

pasta_projeto = Path(__file__).resolve().parent.parent
sys.path.append(str(pasta_projeto / "04-Sensores"))

from simulador import (
    sensor_transito,
    sensor_iluminacao,
    sensor_ambiental
)

conexao = psycopg2.connect(
    host=os.environ["PGHOST"],
    port=os.getenv("PGPORT", "5432"),
    database=os.environ["PGDATABASE"],
    user=os.environ["PGUSER"],
    password=os.environ["PGPASSWORD"]
)

try:
    with conexao.cursor() as cursor:

        for i in range(5):
            transito = sensor_transito()
            iluminacao = sensor_iluminacao()
            ambiental = sensor_ambiental()

            data_hora = datetime.now(timezone.utc)

            cursor.execute("""
                INSERT INTO transito
                (id_sensor, data_hora, veiculos)
                VALUES (%s, %s, %s)
            """, (
                transito["sensor"],
                data_hora,
                transito["veiculos"]
            ))

            cursor.execute("""
                INSERT INTO iluminacao
                (id_sensor, data_hora, status, consumo_w)
                VALUES (%s, %s, %s, %s)
            """, (
                iluminacao["sensor"],
                data_hora,
                iluminacao["status"],
                iluminacao["consumo_w"]
            ))

            cursor.execute("""
                INSERT INTO ambiental
                (id_sensor, data_hora, temperatura, umidade)
                VALUES (%s, %s, %s, %s)
            """, (
                ambiental["sensor"],
                data_hora,
                ambiental["temperatura"],
                ambiental["umidade"]
            ))

            conexao.commit()

            print(f"Ciclo {i + 1}: 3 registros armazenados.")
            time.sleep(5)

    print("Integracao finalizada com sucesso.")

except Exception:
    conexao.rollback()
    raise

finally:
    conexao.close()
