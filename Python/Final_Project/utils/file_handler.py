import json
from datetime import datetime

LOG_FILE = "data/logs.txt"

def log_data(message: str, logfile: str = LOG_FILE) -> None:
    timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    with open(logfile, "a") as f:
        f.write(f"[{timestamp}] {message}\n")

def save_resources(resources, filename: str) -> None:
    with open(filename, "w") as f:
        json.dump([res.__dict__ for res in resources], f, indent=4)
    for res in resources:
        log_data(f"Saved resource: {res}")

def load_resources(filename: str):
    with open(filename, "r") as f:
        return json.load(f)