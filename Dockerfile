FROM python:3.11-slim

# System update ebong Tor install
RUN apt-get update && apt-get install -y tor && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app

# Python libraries install
RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "api.py"]
