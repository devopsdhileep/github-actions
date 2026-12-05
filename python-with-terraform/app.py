import time
from datetime import datetime

while True:
    print(
        f"Hello from Python running inside Kubernetes! Time: {datetime.now()}",
        flush=True
    )
    time.sleep(10)
