import random
import time
from datetime import datetime


def sensor_transito():
    return {
        "sensor": "TR001",
        "tipo": "Transito",
        "local": "Centro",
        "veiculos": random.randint(10, 150)
    }


def sensor_iluminacao():
    status = random.choice(["Ligado", "Desligado", "Falha"])

    return {
        "sensor": "IL001",
        "tipo": "Iluminacao",
        "local": "Lagoa Seca",
        "status": status,
        "consumo_w": random.randint(50, 150) if status == "Ligado" else 0
    }


def sensor_ambiental():
    return {
        "sensor": "AM001",
        "tipo": "Ambiental",
        "local": "Triangulo",
        "temperatura": round(random.uniform(24, 38), 2),
        "umidade": random.randint(30, 80)
    }


def executar_simulacao():
    for i in range(5):
        data = datetime.now().strftime("%d/%m/%Y %H:%M:%S")

        print("\nSmartCariri - Monitoramento Urbano")
        print("Data e hora:", data)
        print(sensor_transito())
        print(sensor_iluminacao())
        print(sensor_ambiental())
        print("-" * 50)

        time.sleep(5)

    print("Simulacao finalizada.")


if __name__ == "__main__":
    executar_simulacao()
